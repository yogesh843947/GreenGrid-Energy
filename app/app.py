from flask import Flask, jsonify, render_template, request
import json
import logging
import os
import time
import uuid

app = Flask(__name__)

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)

VERSION = os.getenv("APP_VERSION", "1.0.0")

DATA_FILE = os.path.join(
    os.path.dirname(__file__),
    "data",
    "facilities.json"
)

# Controlled failure for incident simulation.
# Keep disabled during normal operation.
FAILURE_MODE = os.getenv("FAILURE_MODE", "false").lower() == "true"


def get_facilities():
    with open(DATA_FILE, "r") as file:
        return json.load(file)


@app.before_request
def before_request():
    request.start_time = time.time()
    request.request_id = str(uuid.uuid4())


@app.after_request
def after_request(response):
    duration = time.time() - request.start_time

    app.logger.info(
        "request_id=%s method=%s path=%s status=%s duration=%.4f",
        request.request_id,
        request.method,
        request.path,
        response.status_code,
        duration
    )

    response.headers["X-Request-ID"] = request.request_id
    return response


@app.route("/")
def home():
    if FAILURE_MODE:
        app.logger.error("Controlled application failure")
        return "Application unavailable", 503

    return render_template("index.html", version=VERSION)


@app.route("/health")
def health():
    if FAILURE_MODE:
        return jsonify({
            "status": "unhealthy",
            "version": VERSION
        }), 503

    return jsonify({
        "status": "healthy",
        "version": VERSION
    }), 200


@app.route("/api/facilities")
def facilities():
    if FAILURE_MODE:
        return jsonify({"error": "Service unavailable"}), 503

    return jsonify(get_facilities())


@app.route("/api/summary")
def summary():
    if FAILURE_MODE:
        return jsonify({"error": "Service unavailable"}), 503

    data = get_facilities()

    return jsonify({
        "total_facilities": len(data),
        "total_generation": sum(
            facility["generation"] for facility in data
        ),
        "offline_facilities": sum(
            1 for facility in data
            if facility["status"] == "Offline"
        ),
        "version": VERSION
    })


if __name__ == "__main__":
    app.run(
        host="0.0.0.0",
        port=5000,
        debug=False
    )
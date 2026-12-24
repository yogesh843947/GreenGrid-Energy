
import json
import logging
import os
import time
import uuid

from flask import Flask, jsonify, render_template, request
from prometheus_flask_exporter import PrometheusMetrics


# ==========================================
# Flask Application Initialization
# ==========================================

app = Flask(__name__)

# Prometheus monitoring
metrics = PrometheusMetrics(app)


# ==========================================
# Application Logging
# ==========================================

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(message)s"
)


# ==========================================
# Application Configuration
# ==========================================

VERSION = os.getenv("APP_VERSION", "1.1.0")

DATA_FILE = os.path.join(
    os.path.dirname(__file__),
    "data",
    "facilities.json"
)

# Controlled failure mode
# Enable only during approved incident simulation
FAILURE_MODE = (
    os.getenv("FAILURE_MODE", "false").lower() == "true"
)


# ==========================================
# Load Solar Facility Data
# ==========================================

def get_facilities():

    with open(DATA_FILE, "r", encoding="utf-8") as file:
        return json.load(file)


# ==========================================
# Request Logging
# ==========================================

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


# ==========================================
# Home Dashboard
# ==========================================

@app.route("/")
def home():

    if FAILURE_MODE:

        app.logger.error(
            "Controlled application failure: dashboard unavailable"
        )

        return "Application unavailable", 503

    return render_template(
        "index.html",
        version=VERSION
    )


# ==========================================
# Application Health Check
# ==========================================

@app.route("/health")
def health():

    if FAILURE_MODE:

        app.logger.error(
            "Health check failed: application unhealthy"
        )

        return jsonify({
            "status": "unhealthy",
            "version": VERSION
        }), 503

    return jsonify({
        "status": "healthy",
        "version": VERSION
    }), 200


# ==========================================
# Solar Facilities API
# ==========================================

@app.route("/api/facilities")
def facilities():

    if FAILURE_MODE:

        app.logger.error(
            "Facility API unavailable"
        )

        return jsonify({
            "error": "Service unavailable"
        }), 503

    data = get_facilities()

    return jsonify(data)


# ==========================================
# Solar Generation Summary API
# ==========================================

@app.route("/api/summary")
def summary():

    if FAILURE_MODE:

        app.logger.error(
            "Summary API unavailable"
        )

        return jsonify({
            "error": "Service unavailable"
        }), 503

    data = get_facilities()

    total_facilities = len(data)

    total_generation = sum(
        facility["generation"]
        for facility in data
    )

    offline_facilities = sum(
        1
        for facility in data
        if facility["status"] == "Offline"
    )

    return jsonify({
        "total_facilities": total_facilities,
        "total_generation": total_generation,
        "offline_facilities": offline_facilities,
        "version": VERSION
    })


# ==========================================
# Application Startup
# ==========================================

if __name__ == "__main__":

    app.logger.info(
        "Starting GreenGrid Energy Application version %s",
        VERSION
    )

    app.run(
        host="0.0.0.0",
        port=5000,
        debug=False
    )



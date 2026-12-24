import importlib.util
from pathlib import Path

import pytest


APP_PATH = Path(__file__).resolve().parents[1] / "app" / "app.py"

spec = importlib.util.spec_from_file_location(
    "greengrid_app", APP_PATH
)

module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)


@pytest.fixture
def client(monkeypatch):
    monkeypatch.setattr(module, "FAILURE_MODE", False)
    module.app.config["TESTING"] = True

    with module.app.test_client() as test_client:
        yield test_client


def test_health_check(client):
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json["status"] == "healthy"


def test_facility_data(client):
    response = client.get("/api/facilities")

    assert response.status_code == 200

    facilities = response.json

    assert len(facilities) == 3
    assert facilities[0]["name"] == "Coimbatore Solar Park"
    assert facilities[0]["generation"] == 480
    assert facilities[1]["generation"] == 210
    assert facilities[2]["generation"] == 0


def test_total_generation(client):
    response = client.get("/api/summary")

    assert response.status_code == 200
    assert response.json["total_generation"] == 690
    assert response.json["total_facilities"] == 3
    assert response.json["offline_facilities"] == 1


def test_failure_detection(client, monkeypatch):
    monkeypatch.setattr(module, "FAILURE_MODE", True)

    response = client.get("/health")

    assert response.status_code == 503
    assert response.json["status"] == "unhealthy"
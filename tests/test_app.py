from app import app
import json

def test_home():
    client = app.test_client()
    resp = client.get("/")
    assert resp.status_code == 200
    body = json.loads(resp.data)
    assert "message" in body
    assert body["message"].startswith("Hello from CI/CD demo")

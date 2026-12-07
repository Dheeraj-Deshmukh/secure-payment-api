from app.main import app

def test_home():
    client = app.test_client()
    response = client.get("/")

    assert response.status_code == 200
    assert response.json["status"] == "success"


def test_payment():
    client = app.test_client()

    response = client.post(
        "/payment",
        json={"amount": 500}
    )

    assert response.status_code == 200
    assert response.json["amount"] == 500
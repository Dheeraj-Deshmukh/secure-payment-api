from flask import Flask, jsonify, request

app = Flask(__name__)

@app.route("/")
def home():
    return jsonify({
        "message": "Secure Payment API is running",
        "status": "success"
    })

@app.route("/payment", methods=["POST"])
def payment():
    data = request.get_json()

    return jsonify({
        "message": "Payment request received",
        "amount": data.get("amount")
    }), 200


if __name__ == "__main__":
    app.run(
    host="0.0.0.0",  # nosec B104 - Required for ZAP DAST in GitHub Actions
    port=5000,
    debug=False
)




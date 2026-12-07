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
    app.run(debug=True)

    import hashlib

def insecure_password(password):
    return hashlib.md5(password.encode()).hexdigest()
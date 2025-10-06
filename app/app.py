from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route("/")
def home():
    version = os.getenv("APP_VERSION", "v1")
    return jsonify(message="Hello from CI/CD demo!", version=version)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)


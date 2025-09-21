from flask import Flask, jsonify
import datetime
app = Flask(__name__)

@app.route("/")
def hello():
    return f"<h1>Hello PROD</h1><p>{datetime.datetime.now()}</p>"

@app.route("/health")
def health():
    return jsonify(status="ok", time=str(datetime.datetime.utcnow()))

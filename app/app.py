import os, time
from flask import Flask, jsonify
app = Flask(__name__)
START = time.time()
REQUESTS = {"count": 0}
@app.route("/")
def home():
    REQUESTS["count"] += 1
    return jsonify(service="devops-production-stack", author="Mohammed Zubair Abdul Sattar", role="Junior DevOps Engineer", city="Riyadh", env=os.getenv("APP_ENV", "production"))
@app.route("/health")
def health():
    return jsonify(status="healthy", uptime_seconds=round(time.time() - START, 1))
@app.route("/metrics")
def metrics():
    return (f"# HELP app_requests_total Total requests\n# TYPE app_requests_total counter\n" f"app_requests_total {REQUESTS['count']}\n"), 200, {"Content-Type": "text/plain"}
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

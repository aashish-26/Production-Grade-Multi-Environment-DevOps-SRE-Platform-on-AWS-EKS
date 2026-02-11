from flask import Flask, jsonify, request
import random
import time
import os

app = Flask(__name__)

# Health check (fast)
@app.route('/health')
def health():
    return jsonify({"status": "ok"}), 200

# Readiness check (simulate depending on env var)
@app.route('/ready')
def ready():
    # If STARTUP_FAIL env var present and true, simulate not ready
    if os.getenv('STARTUP_FAIL', 'false').lower() in ['1', 'true', 'yes']:
        return jsonify({"ready": False}), 503
    return jsonify({"ready": True}), 200

@app.route('/fail')
def fail():
    return jsonify({"error": "intentional failure"}), 500

@app.route('/')
def root():
    # Config via env var: failure probability
    p = float(os.getenv('FAIL_PROB', '0.2'))
    latency = float(os.getenv('LATENCY_SEC', '0'))
    v = random.random()
    if v < p:
        return jsonify({"error": "simulated transient failure"}), 500
    if latency > 0:
        time.sleep(latency)
    return jsonify({"message": "hello from failure-prone API", "prob": v})

if __name__ == '__main__':
    port = int(os.getenv('PORT', '8080'))
    app.run(host='0.0.0.0', port=port)

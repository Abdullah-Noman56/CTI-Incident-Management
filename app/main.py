# app/main.py
import sys
import os
sys.path.append(os.path.dirname(os.path.abspath(__file__)))

from flask import Flask, request, jsonify, render_template
from flask_cors import CORS
import queries

app = Flask(__name__)
CORS(app)

@app.route("/")
def index():
    return render_template('index.html')

@app.route("/api/q1", methods=["GET"])
def api_q1():
    start = request.args.get("start")
    end = request.args.get("end")
    if not start or not end:
        return jsonify({"error": "Missing start or end date"}), 400
    data, code = queries.q1(start, end)
    return jsonify(data), code

@app.route("/api/q2", methods=["GET"])
def api_q2():
    country = request.args.get("country")
    severity = request.args.get("severity")
    if not country or not severity:
        return jsonify({"error": "Missing country or severity"}), 400
    data, code = queries.q2(country, severity)
    return jsonify(data), code

@app.route("/api/q3", methods=["GET"])
def api_q3():
    top_n = request.args.get("top_n", type=int)
    if not top_n or top_n <= 0:
        return jsonify({"error": "top_n must be a positive integer"}), 400
    data, code = queries.q3(top_n)
    return jsonify(data), code

@app.route("/api/q4", methods=["GET"])
def api_q4():
    try:
        data, code = queries.q4()
        if not data:
            return jsonify({"message": "No organizations found with all severity levels", "data": []}), 200
        return jsonify(data), code
    except Exception as e:
        return jsonify({"error": str(e)}), 500

@app.route("/api/q5", methods=["GET"])
def api_q5():
    min_crit = request.args.get("min_critical", type=int)
    if min_crit is None or min_crit < 0:
        return jsonify({"error": "min_critical must be a non-negative integer"}), 400
    data, code = queries.q5(min_crit)
    return jsonify(data), code

@app.route("/api/q6", methods=["GET"])
def api_q6():
    include = request.args.get("include_unlinked", default=0, type=int)
    if include not in (0, 1):
        return jsonify({"error": "include_unlinked must be 0 or 1"}), 400
    data, code = queries.q6(include)
    return jsonify(data), code

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
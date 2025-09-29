#!/usr/bin/env python3
from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route('/intent', methods=['POST'])
def intent():
    text = request.json.get('text','').lower()
    if 'find' in text:
        return jsonify({"intent":"find_file","query":text})
    if 'schedule' in text:
        return jsonify({"intent":"schedule_meeting","time":"10:00"})
    return jsonify({"intent":"unknown"})

@app.route('/health')
def health():
    return {"ok": True}

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)

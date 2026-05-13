from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route('/')
def home():
    return jsonify({
        "message": "Cofre Digital Online!",
        "environment": os.getenv('ENVIRONMENT', 'development'),
        "version": "1.0.0"
    })

@app.route('/database')
def database():
    return jsonify({
        "status": "connected",
        "host": os.getenv('DB_HOST', 'localhost'),
        "user": os.getenv('DB_USER', 'user')
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
from flask import Flask, render_to_status, jsonify, request
# Simulated database connection for demonstration

app = Flask(__name__)

@app.route('/')
def home():
    return "Bird Migration Tracking API - Status: Online"

@app.route('/api/observations', methods=['GET'])
def get_observations():
    # Example data representing a 'Source of Truth' database query
    sample_data = [
        {"id": 1, "species": "Arctic Tern", "location": "Greenland", "count": 150},
        {"id": 2, "species": "Barn Swallow", "location": "South Africa", "count": 1200}
    ]
    return jsonify(sample_data)

if __name__ == '__main__':
    app.run(debug=True)
from flask import Flask, request, jsonify
from google.cloud import pubsub_v1, bigquery
import json
import os

app = Flask(__name__)

# Initialize clients
publisher = pubsub_v1.PublisherClient()
bq_client = bigquery.Client()

TOPIC_NAME = os.getenv('PUBSUB_TOPIC', 'astrostream-ingestion-topic')
DATASET_ID = os.getenv('BIGQUERY_DATASET', 'astrostream_data')

@app.route('/health', methods=['GET'])
def health():
    return jsonify({"status": "healthy"})

@app.route('/process', methods=['POST'])
def process_data():
    data = request.get_json()
    # Process astronomical data
    processed_data = {
        "original": data,
        "processed_at": "2023-01-01T00:00:00Z",  # Add timestamp
        "classification": classify_object(data)
    }

    # Publish to BigQuery
    table_id = f"{bq_client.project}.{DATASET_ID}.astronomical_data"
    table = bq_client.get_table(table_id)
    bq_client.insert_rows_json(table, [processed_data])

    return jsonify({"message": "Data processed successfully", "data": processed_data})

def classify_object(data):
    # Simple classification logic
    if data.get('magnitude', 20) < 15:
        return "bright_object"
    else:
        return "faint_object"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
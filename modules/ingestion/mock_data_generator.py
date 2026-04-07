import json
import random
import time
from google.cloud import pubsub_v1

def generate_mock_data(request):
    """Cloud Function to generate mock astronomical data."""
    publisher = pubsub_v1.PublisherClient()
    topic_path = publisher.topic_path('astrostream-project', 'astrostream-ingestion-topic')  # Update with actual project

    # Generate mock astronomical data
    data = {
        "timestamp": int(time.time()),
        "object_id": f"ASTRO_{random.randint(1000, 9999)}",
        "ra": random.uniform(0, 360),
        "dec": random.uniform(-90, 90),
        "magnitude": random.uniform(10, 25),
        "flux": random.uniform(0.1, 1000),
        "classification": random.choice(["star", "galaxy", "nebula", "quasar"])
    }

    # Publish to Pub/Sub
    message = json.dumps(data).encode('utf-8')
    future = publisher.publish(topic_path, message)
    print(f"Published message ID: {future.result()}")

    return "Mock data generated and published", 200
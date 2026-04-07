#!/usr/bin/env python3
import os
import sys
from google.cloud import pubsub_v1

os.environ['PUBSUB_EMULATOR_HOST'] = 'localhost:8085'
os.environ['GOOGLE_CLOUD_PROJECT'] = 'astrostream-project'

publisher = pubsub_v1.PublisherClient()
subscriber = pubsub_v1.SubscriberClient()

topic_path = publisher.topic_path('astrostream-project', 'astrostream-ingestion-topic')
subscription_path = subscriber.subscription_path('astrostream-project', 'test-sub')

if len(sys.argv) > 1 and sys.argv[1] == 'create':
    try:
        publisher.create_topic(request={"name": topic_path})
        print("Topic created")
    except Exception as e:
        print(f"Topic creation failed: {e}")

    try:
        subscriber.create_subscription(request={"name": subscription_path, "topic": topic_path})
        print("Subscription created")
    except Exception as e:
        print(f"Subscription creation failed: {e}")

elif len(sys.argv) > 1 and sys.argv[1] == 'publish':
    message = sys.argv[2] if len(sys.argv) > 2 else "test data"
    future = publisher.publish(topic_path, message.encode('utf-8'))
    print(f"Published: {message}")

elif len(sys.argv) > 1 and sys.argv[1] == 'pull':
    response = subscriber.pull(request={"subscription": subscription_path, "max_messages": 1})
    for msg in response.received_messages:
        print(f"Received: {msg.message.data.decode('utf-8')}")
        subscriber.acknowledge(request={"subscription": subscription_path, "ack_ids": [msg.ack_id]})

else:
    print("Usage: python pubsub_test.py create|publish [message]|pull")
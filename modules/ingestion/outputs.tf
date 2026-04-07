output "pubsub_topic_name" {
  description = "The Pub/Sub topic name"
  value       = google_pubsub_topic.astrostream_topic.name
}
output "bigquery_dataset_id" {
  description = "The BigQuery dataset ID"
  value       = google_bigquery_dataset.astrostream_dataset.dataset_id
}

output "data_lake_bucket_name" {
  description = "The Cloud Storage bucket name for data lake"
  value       = google_storage_bucket.data_lake_bucket.name
}
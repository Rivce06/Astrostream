resource "google_pubsub_topic" "astrostream_topic" {
  name = "astrostream-ingestion-topic"
}

resource "google_storage_bucket" "function_bucket" {
  count         = var.is_production ? 0 : 1
  name          = "${var.project_id}-astrostream-functions"
  location      = var.region
  force_destroy = true
}

resource "google_storage_bucket_object" "function_zip" {
  count  = var.is_production ? 0 : 1
  name   = "mock-data-generator-${data.archive_file.function_zip[count.index].output_md5}.zip"
  bucket = google_storage_bucket.function_bucket[count.index].name
  source = data.archive_file.function_zip[count.index].output_path
}

data "archive_file" "function_zip" {
  count       = var.is_production ? 0 : 1
  type        = "zip"
  output_path = "/tmp/mock-data-generator.zip"
  source {
    content  = file("${path.module}/mock_data_generator.py")
    filename = "main.py"
  }
  source {
    content  = "flask\nfunctions-framework\ngoogle-cloud-pubsub"
    filename = "requirements.txt"
  }
}

resource "google_cloudfunctions_function" "mock_data_generator" {
  count                 = var.is_production ? 0 : 1
  name                  = "mock-data-generator"
  description           = "Generates mock astronomical data for development"
  runtime               = "python39"
  available_memory_mb   = 256
  source_archive_bucket = google_storage_bucket.function_bucket[count.index].name
  source_archive_object = google_storage_bucket_object.function_zip[count.index].name
  trigger_http          = true
  entry_point           = "generate_mock_data"
  environment_variables = {
    TOPIC_NAME = google_pubsub_topic.astrostream_topic.name
  }
}

resource "google_cloud_scheduler_job" "mock_data_scheduler" {
  count       = var.is_production ? 0 : 1
  name        = "mock-data-scheduler"
  description = "Schedules mock data generation every 5 minutes"
  schedule    = "*/5 * * * *"
  time_zone   = "America/New_York"

  http_target {
    http_method = "GET"
    uri         = google_cloudfunctions_function.mock_data_generator[count.index].https_trigger_url
  }
}
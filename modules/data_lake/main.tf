resource "google_bigquery_dataset" "astrostream_dataset" {
  dataset_id    = "astrostream_data"
  friendly_name = "AstroStream Data Lake"
  description   = "Dataset for astronomical data storage"
  location      = var.region
}

resource "google_storage_bucket" "data_lake_bucket" {
  name          = "${var.project_id}-astrostream-data-lake"
  location      = var.region
  force_destroy = true

  versioning {
    enabled = true
  }

  lifecycle_rule {
    condition {
      age = var.is_production ? 365 : 30
    }
    action {
      type = "Delete"
    }
  }
}
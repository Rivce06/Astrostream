resource "google_container_cluster" "astrostream_gke" {
  name               = "astrostream-cluster"
  location           = var.region
  initial_node_count = var.is_production ? 3 : 1

  node_config {
    machine_type = var.is_production ? "n1-standard-2" : "n1-standard-1"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform"
    ]
  }

  # Enable Workload Identity
  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }

  # Enable logging and monitoring
  logging_service    = "logging.googleapis.com/kubernetes"
  monitoring_service = "monitoring.googleapis.com/kubernetes"
}
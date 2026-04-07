output "cluster_name" {
  description = "The GKE cluster name"
  value       = google_container_cluster.astrostream_gke.name
}

output "cluster_endpoint" {
  description = "The GKE cluster endpoint"
  value       = google_container_cluster.astrostream_gke.endpoint
}

output "cluster_ca_certificate" {
  description = "The GKE cluster CA certificate"
  value       = google_container_cluster.astrostream_gke.master_auth[0].cluster_ca_certificate
}
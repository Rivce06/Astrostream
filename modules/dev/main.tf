data "google_client_config" "default" {}

module "workload_identity" {
  source = "/workspaces/Astrostream/modules/workload_identity"
}

module "ingestion" {
  source = "/workspaces/Astrostream/modules/ingestion"
  is_production = var.is_production
}

module "gke" {
  source = "/workspaces/Astrostream/modules/gke"
}

module "argocd" {
  source = "/workspaces/Astrostream/modules/argocd"
  gke_cluster_endpoint = module.gke.cluster_endpoint
  gke_access_token = data.google_client_config.default.access_token
  gke_ca_certificate = module.gke.cluster_ca_certificate
}

module "data_lake" {
  source = "/workspaces/Astrostream/modules/data_lake"
}

module "observability" {
  source = "/workspaces/Astrostream/modules/observability"
  gke_cluster_endpoint = module.gke.cluster_endpoint
  gke_access_token = data.google_client_config.default.access_token
  gke_ca_certificate = module.gke.cluster_ca_certificate
}
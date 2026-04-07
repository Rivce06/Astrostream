variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region"
  type        = string
  default     = "us-central1"
}

variable "is_production" {
  description = "Whether this is production environment"
  type        = bool
  default     = false
}

variable "gke_cluster_endpoint" {
  description = "The GKE cluster endpoint"
  type        = string
}

variable "gke_access_token" {
  description = "The access token for GKE"
  type        = string
}

variable "gke_ca_certificate" {
  description = "The CA certificate for GKE"
  type        = string
}
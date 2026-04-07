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
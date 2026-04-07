variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "github_repository" {
  description = "The GitHub repository in the format 'owner/repo'"
  type        = string
  default     = "your-org/astrostream"
}
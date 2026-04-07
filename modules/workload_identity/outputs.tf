output "workload_identity_provider" {
  description = "The workload identity provider name"
  value       = google_iam_workload_identity_pool_provider.github_provider.name
}

output "service_account_email" {
  description = "The service account email for GitHub Actions"
  value       = google_service_account.github_actions_sa.email
}
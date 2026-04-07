output "prometheus_namespace" {
  description = "The namespace where Prometheus is deployed"
  value       = helm_release.prometheus.namespace
}

output "grafana_namespace" {
  description = "The namespace where Grafana is deployed"
  value       = helm_release.grafana.namespace
}
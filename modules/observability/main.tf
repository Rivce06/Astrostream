provider "helm" {
  kubernetes {
    host                   = "https://${var.gke_cluster_endpoint}"
    token                  = var.gke_access_token
    cluster_ca_certificate = base64decode(var.gke_ca_certificate)
  }
}

resource "helm_release" "prometheus" {
  name       = "prometheus"
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "prometheus"
  version    = "23.0.0"

  namespace = "monitoring"
  create_namespace = true

  values = [
    yamlencode({
      server = {
        persistentVolume = {
          enabled = var.is_production
        }
      }
    })
  ]
}

resource "helm_release" "grafana" {
  name       = "grafana"
  repository = "https://grafana.github.io/helm-charts"
  chart      = "grafana"
  version    = "6.58.0"

  namespace = "monitoring"

  values = [
    yamlencode({
      adminPassword = "admin"  # Change in production
      service = {
        type = "LoadBalancer"
      }
      persistence = {
        enabled = var.is_production
      }
    })
  ]
}
provider "helm" {
  kubernetes {
    host                   = "https://${var.gke_cluster_endpoint}"
    token                  = var.gke_access_token
    cluster_ca_certificate = base64decode(var.gke_ca_certificate)
  }
}

resource "helm_release" "argocd" {
  name       = "argocd"
  repository = "https://argoproj.github.io/argo-helm"
  chart      = "argo-cd"
  version    = "5.46.0"

  namespace = "argocd"
  create_namespace = true

  values = [
    yamlencode({
      server = {
        service = {
          type = "LoadBalancer"
        }
      }
      configs = {
        secret = {
          argocdServerAdminPassword = bcrypt("admin")  # Change in production
        }
      }
    })
  ]
}
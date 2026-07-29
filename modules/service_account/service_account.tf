resource "kubernetes_service_account_v1" "registry_secret_sa" {
  metadata {
    name      = "registry-secret-sa"
    namespace = var.namespace_name
  }

  image_pull_secret {
    name = kubernetes_secret_v1.registry_secret.metadata[0].name
  }
}
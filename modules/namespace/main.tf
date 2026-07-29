resource "kubernetes_namespace_v1" "namespace" {
  metadata {
    name = var.namespace_name
    labels = {
      environment = var.environment
      managed_by  = "terraform"
      team        = "DevOps"
    }
    annotations = {
      "description" = var.description_annotations
    }
  }
}
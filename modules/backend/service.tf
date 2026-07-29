resource "kubernetes_service_v1" "backend_tasks_svc" {
  metadata {
    name      = local.backend_service_name
    namespace = var.namespace_name
    labels = {
      app = local.backend_service_name
    }
  }

  spec {
    selector = {
      app = local.app_name
    }

    port {
      port        = var.backend_svc_port
      target_port = var.backend_svc_port
    }
    type = "ClusterIP"
  }
}
resource "kubernetes_service_v1" "client_tasks_svc" {
  metadata {
    name      = local.service_name
    namespace = var.namespace_name

    labels = {
      app = local.service_name
    }
  }

  spec {
    selector = {
      app = local.client_app_name
    }
    port {
      port        = 80
      target_port = var.client_port
    }
    type = "ClusterIP"
  }
}

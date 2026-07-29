resource "kubernetes_service" "tasks_db_svc" {
  metadata {
    name      = var.metadata_name
    namespace = var.namespace_name

    labels = {
      app = var.metadata_name
    }
  }


  spec {
    selector = {
      app = var.metadata_name
    }

    port {
      port        = var.postgres_port
      target_port = var.postgres_port
    }
    cluster_ip = "None"
  }
}

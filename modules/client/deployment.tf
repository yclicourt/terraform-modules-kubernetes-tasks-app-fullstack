resource "kubernetes_deployment_v1" "client" {

  metadata {
    name      = local.client_app_name
    namespace = var.namespace_name

    labels = {
      app = local.client_app_name
    }
  }

  spec {
    selector {
      match_labels = {
        app = local.client_app_name
      }

    }
    template {
      metadata {
        labels = {
          app = local.client_app_name
        }
        annotations = {
          config-map-checksum = sha256(jsonencode(var.app_config))
        }
      }
      spec {
        service_account_name = var.client_sa
        container {
          name              = "client-tasks-web"
          image             = var.image_container
          image_pull_policy = "Always"
          port {
            container_port = var.client_port
          }
          env_from {
            config_map_ref {
              name = var.app_config
            }
          }
        }
      }
    }
  }

}

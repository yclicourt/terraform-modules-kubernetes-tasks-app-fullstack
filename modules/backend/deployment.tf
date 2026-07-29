resource "kubernetes_deployment_v1" "backend" {
  metadata {
    name      = local.app_name
    namespace = var.namespace_name
  }

  spec {
    selector {
      match_labels = {
        app = local.app_name
      }
    }
    template {
      metadata {
        labels = {
          app     = local.app_name
          version = "v1.0.0"
        }
        annotations = {
          secret-checksum     = sha256(jsonencode(var.backend_secret))
          config-map-checksum = sha256(jsonencode(var.app_config))
        }
      }
      spec {
        service_account_name = var.backend_sa
        init_container {
          name    = "run-migrations"
          image   = var.image_container
          command = ["python", "manage.py", "migrate", "--noinput"]
          env_from {
            secret_ref {
              name = var.backend_secret
            }
          }
          env_from {
            config_map_ref {
              name = var.app_config
            }
          }
        }
        container {
          name              = "backend-tasks-app"
          image             = var.image_container
          image_pull_policy = "Always"
          port {
            container_port = var.backend_svc_port
          }
          env_from {
            secret_ref {
              name = var.backend_secret
            }
          }

          env_from {
            config_map_ref {
              name = var.app_config
            }
          }
          resources {
            limits = {
              memory = "512Mi"
              cpu    = "1000m"
            }
            requests = {
              memory = "256Mi"
              cpu    = "500m"
            }
          }
        }

      }

    }

  }
}

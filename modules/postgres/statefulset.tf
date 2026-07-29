resource "kubernetes_stateful_set_v1" "postgres" {
  metadata {
    name      = var.metadata_name
    namespace = var.namespace_name
  }

  spec {
    service_name = kubernetes_service.tasks_db_svc.metadata[0].name
    replicas     = 1
    selector {
      match_labels = {
        app = var.metadata_name
      }
    }

    template {
      metadata {
        labels = {
          app = var.metadata_name
        }
      }
      spec {
        service_account_name = var.postgres_sa
        container {
          name              = "tasks-db"
          image             = var.image_container
          image_pull_policy = "Always"
          port {
            container_port = 5432
          }
          env {
            name = "POSTGRES_DB"
            value_from {
              secret_key_ref {
                name = var.postgres_secret
                key  = "POSTGRES_DB"
              }
            }
          }
          env {
            name = "POSTGRES_USER"
            value_from {
              secret_key_ref {
                name = var.postgres_secret
                key  = "POSTGRES_USER"
              }
            }
          }

          env {
            name = "POSTGRES_PASSWORD"
            value_from {
              secret_key_ref {
                name = var.postgres_secret
                key  = "POSTGRES_PASSWORD"
              }
            }
          }
          volume_mount {
            name       = "postgres-data"
            mount_path = "/var/lib/postgresql/data"
          }
        }

      }
    }
    volume_claim_template {
      metadata {
        name      = "postgres-data"
        namespace = var.namespace_name
        labels = {
          app = "postgres-data"
        }
      }
      spec {
        access_modes       = ["ReadWriteOnce"]
        storage_class_name = "local-path"
        resources {
          requests = {
            storage = "2Gi"
          }
        }
      }
    }
  }
}

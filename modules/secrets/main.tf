
resource "kubernetes_secret_v1" "env_secret" {
  metadata {
    name      = "env-secret"
    namespace = var.namespace_name
  }

  data = {
    POSTGRES_USER : var.database_user
    POSTGRES_PASSWORD : var.database_password
    POSTGRES_DB : var.database_name
    DB_USER : var.database_user
    DB_PASSWORD : var.database_password
    SECRET_KEY : var.secret_key
  }

  type = "Opaque"
}

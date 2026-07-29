resource "kubernetes_config_map_v1" "app_config" {
  metadata {
    name      = "app-config"
    namespace = var.namespace_name
  }
  data = {
    DB_HOST                  = var.database_host,
    DB_PORT                  = tostring(var.database_port),
    CORS_ALLOWED_ORIGINS     = join(",", var.origin_client),
    ALLOWED_HOSTS            = join(",", var.allow_hosts),
    DEBUG                    = tostring(var.debug)
    VITE_API_URL_PLACEHOLDER = var.backend_url
  }
}

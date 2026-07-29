resource "kubernetes_ingress_v1" "ingress_backend" {

  metadata {
    name      = local.ingress_name_backend
    namespace = var.namespace_name

    annotations = {
      "kubernetes.io/ingress.class"                         = "traefik"
      "traefik.ingress.kubernetes.io/router.entrypoints"    = "web"
      "traefik.ingress.kubernetes.io/service.serversscheme" = "http"
      "traefik.ingress.kubernetes.io/router.priority"       = "10"
    }
  }
  spec {

    rule {
      host = "api-tasks.local"

      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = var.backend_service_name
              port {
                number = 8000
              }
            }
          }
        }
      }
    }
  }
}

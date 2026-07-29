resource "kubernetes_ingress_v1" "ingress_client" {

  metadata {
    name      = local.ingress_name_client
    namespace = var.namespace_name

    annotations = {
      "kubernetes.io/ingress.class"                      = "traefik"
      "traefik.ingress.kubernetes.io/router.priority"    = "10000"
      "traefik.ingress.kubernetes.io/router.pathmatcher" = "PathPrefix"
    }
  }
  spec {

    rule {
      host = "tasks-app.local"

      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = var.client_service_name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}

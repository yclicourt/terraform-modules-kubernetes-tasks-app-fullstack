output "app_config" {
  value = kubernetes_config_map_v1.app_config.metadata[0].name
}
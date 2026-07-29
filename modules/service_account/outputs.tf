output "tasks_app_sa" {
  value = kubernetes_service_account_v1.registry_secret_sa.metadata[0].name
}

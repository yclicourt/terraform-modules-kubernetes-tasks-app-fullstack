output "client_service" {
  value = kubernetes_service_v1.client_tasks_svc.metadata[0].name
}
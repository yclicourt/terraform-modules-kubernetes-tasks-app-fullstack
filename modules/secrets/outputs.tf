output "env_secret" {
  value = kubernetes_secret_v1.env_secret.metadata[0].name
}
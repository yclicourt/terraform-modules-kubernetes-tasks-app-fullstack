variable "namespace_name" {
  type = string
}

variable "metadata_name" {
  description = "Metadata description"
  type        = string
  default     = "postgres-tasks-db-svc"
}

variable "postgres_port" {
  description = "Port denomination"
  type        = number
  default     = 5432
}

variable "image_container" {
  description = "Image container"
  type        = string
  default     = "registry.local:5443/oficial-images/postgres:alpine"
}

variable "postgres_secret" {
  type = string
}

variable "postgres_sa" {
  type = string
}

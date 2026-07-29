variable "namespace_name" {
  type = string
}

variable "image_container" {
  description = "Image container description"
  type        = string
  default     = "registry.local:5443/backend-django-tasks/backend-django-tasks"
}

variable "backend_secret" {
  type = string
}


variable "backend_svc_port" {
  description = "Backend service port"
  type        = number
  default     = 8000
}

variable "app_config" {
  type = string
}

variable "backend_sa" {
  type = string
}
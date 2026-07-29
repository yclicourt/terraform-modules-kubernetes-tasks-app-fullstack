variable "namespace_name" {
  type = string
}

variable "image_container" {
  description = "Image container description"
  type        = string
  default     = "registry.local:5443/frontend-react-tasks/frontend-react-tasks"
}

variable "client_port" {
  description = "Client port description"
  type        = number
  default     = 8080
}

variable "app_config" {
  type = string
}

variable "client_sa" {
  type = string
}

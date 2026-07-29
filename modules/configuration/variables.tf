variable "namespace_name" {
  type = string
}

variable "database_host" {
  type = string
}

variable "database_port" {
  type = number
}

variable "origin_client" {
  type = list(string)
}

variable "allow_hosts" {
  type = list(string)
}

variable "debug" {
  type = bool
}

variable "backend_url" {
  type = string
}

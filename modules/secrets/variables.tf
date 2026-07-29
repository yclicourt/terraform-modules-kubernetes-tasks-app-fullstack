
variable "namespace_name" {
  type = string
}

variable "database_user" {
  description = "Description user database"
  type        = string
}

variable "database_password" {
  type = string
}

variable "database_name" {
  description = "Description name database"
  type        = string
}

variable "secret_key" {
  type = string
}

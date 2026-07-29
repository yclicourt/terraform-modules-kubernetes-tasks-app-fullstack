variable "namespace_name" {
  description = "Namespace denomination"
  type        = string
  default     = "tasks-app"
}


variable "environment" {
  description = "Deployment Environment"
  type        = string


  validation {
    condition = contains([
      "dev", "staging", "prod"
    ], var.environment)
    error_message = "Environment must be dev, staging or prod"
  }
}

variable "description_annotations" {
  description = "Description development environment namespace"
  type        = string

  validation {
    condition     = length(var.description_annotations) > 3
    error_message = "Description must be contains more than 3 characters"
  }
}

variable "database_password" {
  description = "Description password database"
  type        = string
  sensitive   = true
}

variable "database_user" {
  description = "Description user database"
  type        = string
  sensitive   = true
}

variable "database_name" {
  description = "Description name database"
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Description secret key value"
  type        = string
  sensitive   = true
}


variable "database_host" {
  description = "Description host database"
  type        = string
}

variable "database_port" {
  description = "Description port database"
  type        = number
}

variable "origin_client" {
  description = "Description cors origin client"
  type        = list(string)
}

variable "allow_hosts" {
  description = "Description allowed hosts"
  type        = list(string)
}

variable "debug" {
  description = "Description debug mode"
  type        = bool
}

variable "backend_url" {
  description = "Description backend_url"
  type        = string
}

variable "registry_server" {
  description = "Description registry server"
  type        = string
  sensitive   = true
}

variable "registry_user" {
  description = "Description registry user"
  type        = string
  sensitive   = true
}

variable "registry_password" {
  description = "Description registry password"
  type        = string
  sensitive   = true
}

variable "registry_email" {
  description = "Description registry email"
  type        = string
  sensitive   = true
}

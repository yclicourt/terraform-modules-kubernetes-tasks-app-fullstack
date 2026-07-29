module "namespace" {
  source                  = "./modules/namespace"
  namespace_name          = var.namespace_name
  environment             = var.environment
  description_annotations = var.description_annotations
}

module "postgres" {
  source          = "./modules/postgres"
  namespace_name  = module.namespace.namespace_name
  postgres_secret = module.secret.env_secret
  postgres_sa     = module.service_account.tasks_app_sa

}

module "backend" {
  source         = "./modules/backend"
  namespace_name = module.namespace.namespace_name
  app_config     = module.config.app_config
  backend_secret = module.secret.env_secret
  backend_sa     = module.service_account.tasks_app_sa
  depends_on     = [module.postgres]

}

module "client" {
  source         = "./modules/client"
  app_config     = module.config.app_config
  namespace_name = module.namespace.namespace_name
  client_sa      = module.service_account.tasks_app_sa
  depends_on     = [module.backend]
}

module "secret" {
  source            = "./modules/secrets"
  namespace_name    = module.namespace.namespace_name
  database_name     = var.database_name
  database_password = var.database_password
  database_user     = var.database_user
  secret_key        = var.secret_key
}

module "config" {
  source         = "./modules/configuration"
  namespace_name = module.namespace.namespace_name
  database_port  = var.database_port
  database_host  = var.database_host
  allow_hosts    = var.allow_hosts
  origin_client  = var.origin_client
  debug          = var.debug
  backend_url    = var.backend_url
}

module "service_account" {
  source            = "./modules/service_account"
  namespace_name    = module.namespace.namespace_name
  registry_server   = var.registry_server
  registry_email    = var.registry_email
  registry_password = var.registry_password
  registry_user     = var.registry_user
}

module "ingress" {
  source               = "./modules/ingress"
  namespace_name       = module.namespace.namespace_name
  backend_service_name = local.backend_service_name
  client_service_name  = local.client_service_name
}

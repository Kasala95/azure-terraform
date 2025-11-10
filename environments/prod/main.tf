module "network" {
  source = "../../modules/network"
  env    = "prod"
  location = var.location
  vnet_address_space = var.vnet_address_space
  frontend_subnet_address_prefix = var.frontend_subnet_address_prefix
  backend_subnet_address_prefix = var.backend_subnet_address_prefix
  pe_subnet_address_prefix = var.pe_subnet_address_prefix
}

module "app_service" {
  source = "../../modules/app_service"
  env    = "prod"
  location = var.location
  resource_group_name = module.network.resource_group_name
  app_service_plan_sku = var.app_service_plan_sku
  frontend_subnet_id = module.network.frontend_subnet_id
  backend_subnet_id = module.network.backend_subnet_id
}

module "database" {
  source = "../../modules/database"
  env    = "prod"
  location = var.location
  resource_group_name = module.network.resource_group_name
  sql_server_admin_login = var.sql_server_admin_login
  sql_server_admin_password = var.sql_server_admin_password
  sql_database_sku = var.sql_database_sku
  pe_subnet_id = module.network.pe_subnet_id
  vnet_id = module.network.vnet_id
  private_dns_zone_blob_id = module.network.private_dns_zone_blob_id
}

module "storage" {
  source = "../../modules/storage"
  env    = "prod"
  location = var.location
  resource_group_name = module.network.resource_group_name
  storage_account_tier = var.storage_account_tier
  storage_account_replication_type = var.storage_account_replication_type
  pe_subnet_id = module.network.pe_subnet_id
  vnet_id = module.network.vnet_id
  private_dns_zone_blob_id = module.network.private_dns_zone_blob_id
  backend_identity_principal_id = module.app_service.backend_identity_principal_id
  private_dns_zone_blob_id = module.network.private_dns_zone_blob_id
}

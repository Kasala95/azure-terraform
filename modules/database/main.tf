resource "azurerm_sql_server" "sql" {
  name                         = "sql-${var.env}"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.sql_server_admin_login
  administrator_login_password = var.sql_server_admin_password

  dynamic "azuread_administrator" {
    for_each = var.sql_admin_object_id != null ? [1] : []
    content {
      login_username = "sqladmin"
      object_id      = var.sql_admin_object_id
    }
  }
}

resource "azurerm_sql_database" "sqldb" {
  name                = "sqldb-${var.env}"
  resource_group_name = var.resource_group_name
  location            = var.location
  server_name         = azurerm_sql_server.sql.name
  sku_name            = var.sql_database_sku
}

resource "azurerm_private_endpoint" "sql_pe" {
  name                = "pe-sql-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = var.pe_subnet_id

  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [var.private_dns_zone_sql_id]
  }

  private_service_connection {
    name                           = "psc-sql-${var.env}"
    private_connection_resource_id = azurerm_sql_server.sql.id
    is_manual_connection           = false
    subresource_names              = ["sqlServer"]
  }
}

output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}

output "frontend_subnet_id" {
  value = azurerm_subnet.frontend.id
}

output "backend_subnet_id" {
  value = azurerm_subnet.backend.id
}

output "pe_subnet_id" {
  value = azurerm_subnet.pe.id
}

output "private_dns_zone_sql_id" {
  value = azurerm_private_dns_zone.sql_dns_zone.id
}

output "private_dns_zone_blob_id" {
  value = azurerm_private_dns_zone.blob_dns_zone.id
}

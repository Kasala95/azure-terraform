output "frontend_identity_principal_id" {
  value = azurerm_app_service.frontend.identity[0].principal_id
}

output "backend_identity_principal_id" {
  value = azurerm_app_service.backend.identity[0].principal_id
}

output "frontend_app_name" {
  value = azurerm_app_service.frontend.name
}

output "backend_app_name" {
  value = azurerm_app_service.backend.name
}

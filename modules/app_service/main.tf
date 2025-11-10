resource "azurerm_app_service_plan" "asp" {
  name                = "asp-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  kind                = "Linux"
  reserved            = true

  sku {
    tier = var.app_service_plan_tier
    size = var.app_service_plan_size
  }
}

resource "azurerm_app_service" "frontend" {
  name                = "app-frontend-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  app_service_plan_id = azurerm_app_service_plan.asp.id

  site_config {
    linux_fx_version = "DOTNETCORE|6.0"
  }

  identity {
    type = "SystemAssigned"
  }

  https_only = true
}

resource "azurerm_app_service" "backend" {
  name                = "app-backend-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  app_service_plan_id = azurerm_app_service_plan.asp.id

  site_config {
    linux_fx_version = "DOTNETCORE|6.0"
  }

  identity {
    type = "SystemAssigned"
  }

  https_only = true
}

resource "azurerm_app_service_virtual_network_swift_connection" "frontend" {
  app_service_id = azurerm_app_service.frontend.id
  subnet_id      = var.frontend_subnet_id
}

resource "azurerm_app_service_virtual_network_swift_connection" "backend" {
  app_service_id = azurerm_app_service.backend.id
  subnet_id      = var.backend_subnet_id
}

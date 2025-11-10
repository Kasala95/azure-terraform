terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# backend "azurerm" {
#   resource_group_name  = "rg-tfstate"
#   storage_account_name = "sttfstate"
#   container_name       = "tfstate"
#   key                  = "terraform.tfstate"
# }

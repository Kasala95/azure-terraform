variable "env" {
  description = "Environment name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "storage_account_tier" {
  description = "Storage account tier"
  type        = string
}

variable "storage_account_replication_type" {
  description = "Storage account replication type"
  type        = string
}

variable "pe_subnet_id" {
  description = "Private Endpoint subnet ID"
  type        = string
}

variable "vnet_id" {
  description = "VNet ID"
  type        = string
}

variable "backend_identity_principal_id" {
    description = "Backend App Service Managed Identity Principal ID"
    type        = string
}

variable "private_dns_zone_blob_id" {
  description = "Private DNS Zone ID for Blob Storage"
  type        = string
}

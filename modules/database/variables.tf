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

variable "sql_admin_object_id" {
  description = "The object ID of the Azure AD user or group that will be the SQL admin."
  type        = string
  default     = null
}

variable "sql_server_admin_login" {
    description = "SQL Server admin login"
    type        = string
    default = null
}

variable "sql_server_admin_password" {
    description = "SQL Server admin password"
    type        = string
    default = null
    sensitive = true
}

variable "sql_database_sku" {
  description = "SQL Database SKU"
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

variable "private_dns_zone_sql_id" {
  description = "Private DNS Zone ID for SQL"
  type        = string
}

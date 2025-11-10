variable "env" {
  description = "Environment name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}

variable "vnet_address_space" {
  description = "VNet address space"
  type        = list(string)
}

variable "frontend_subnet_address_prefix" {
  description = "Frontend subnet address prefix"
  type        = string
}

variable "backend_subnet_address_prefix" {
  description = "Backend subnet address prefix"
  type        = string
}

variable "pe_subnet_address_prefix" {
  description = "Private Endpoint subnet address prefix"
  type        = string
}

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

variable "app_service_plan_tier" {
  description = "App Service Plan Tier"
  type        = string
}

variable "app_service_plan_size" {
  description = "App Service Plan Size"
  type        = string
}

variable "frontend_subnet_id" {
  description = "Frontend subnet ID"
  type        = string
}

variable "backend_subnet_id" {
  description = "Backend subnet ID"
  type        = string
}

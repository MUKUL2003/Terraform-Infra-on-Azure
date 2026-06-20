# ============================================================
# modules/networking — variables.tf
# ============================================================

variable "project_name" {
  description = "Short project name used in resource naming."
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev | staging | prod)."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "vnet_address_space" {
  description = "CIDR block for the Virtual Network."
  type        = string
}

variable "frontend_subnet_prefix" {
  description = "CIDR for the Application Gateway subnet."
  type        = string
}

variable "backend_subnet_prefix" {
  description = "CIDR for the VMSS subnet."
  type        = string
}

variable "data_subnet_prefix" {
  description = "CIDR for the database / cache subnet."
  type        = string
}

variable "ssl_cert_secret_id" {
  description = "Key Vault secret ID for the Application Gateway SSL certificate."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Tags applied to every resource in this module."
  type        = map(string)
  default     = {}
}

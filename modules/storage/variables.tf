# ============================================================
# modules/storage — variables.tf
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
  description = "Azure region for primary resources."
  type        = string
}

variable "secondary_location" {
  description = "Azure region for SQL geo-replication secondary."
  type        = string
  default     = "westus2"
}

variable "resource_group_name" {
  description = "Name of the resource group to deploy into."
  type        = string
}

variable "backend_subnet_id" {
  description = "Subnet ID of the app tier — granted access to Storage Account and Key Vault."
  type        = string
}

variable "data_subnet_id" {
  description = "Subnet ID of the data tier — used for SQL private endpoint and Redis VNet injection."
  type        = string
}

variable "sql_sku_name" {
  description = "Azure SQL Database SKU name (e.g. GP_Gen5_2, BC_Gen5_4)."
  type        = string
  default     = "GP_Gen5_2"
}

variable "sql_max_size_gb" {
  description = "Maximum storage for the SQL database in GB."
  type        = number
  default     = 100
}

variable "sql_admin_username" {
  description = "SQL Server administrator login name."
  type        = string
  default     = "sqladmin"
}

variable "aad_admin_username" {
  description = "AAD user/group to set as SQL AAD administrator."
  type        = string
}

variable "aad_admin_object_id" {
  description = "Object ID of the AAD SQL admin."
  type        = string
}

variable "backup_retention_days" {
  description = "Short-term SQL backup retention in days (1–35)."
  type        = number
  default     = 7
}

variable "redis_capacity" {
  description = "Redis cache capacity (P family: 1–4)."
  type        = number
  default     = 1
}

variable "storage_replication_type" {
  description = "Replication type for the Storage Account (LRS | GRS | RAGRS | ZRS)."
  type        = string
  default     = "GRS"
}

variable "vmss_identity_principal_id" {
  description = "Principal ID of the VMSS managed identity — granted Key Vault secret read."
  type        = string
}

variable "tags" {
  description = "Tags applied to every resource in this module."
  type        = map(string)
  default     = {}
}

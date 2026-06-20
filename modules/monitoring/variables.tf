# ============================================================
# modules/monitoring — variables.tf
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

variable "resource_group_name" {
  description = "Name of the resource group to deploy into."
  type        = string
}

variable "vmss_id" {
  description = "Resource ID of the VMSS — used for metric alerts and diagnostic settings."
  type        = string
}

variable "sql_database_id" {
  description = "Resource ID of the Azure SQL Database — used for diagnostic settings."
  type        = string
}

variable "appgw_id" {
  description = "Resource ID of the Application Gateway — used for diagnostic settings."
  type        = string
}

variable "alert_email" {
  description = "Email address to receive Azure Monitor alert notifications."
  type        = string
}

variable "log_retention_days" {
  description = "Retention period in days for the Log Analytics workspace."
  type        = number
  default     = 30
}

variable "cpu_alert_threshold" {
  description = "CPU % at which the high-CPU alert fires."
  type        = number
  default     = 80
}

variable "tags" {
  description = "Tags applied to every resource in this module."
  type        = map(string)
  default     = {}
}

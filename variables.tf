# ============================================================
# Root — variables.tf
# ============================================================

# ── General ──────────────────────────────────────────────────
variable "project_name" {
  description = "Short name used as a prefix for every resource (lowercase, no spaces)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9-]{2,20}$", var.project_name))
    error_message = "project_name must be 2-20 lowercase alphanumeric characters or hyphens."
  }
}

variable "environment" {
  description = "Deployment environment: dev | staging | prod."
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "environment must be one of: dev, staging, prod."
  }
}

variable "location" {
  description = "Primary Azure region for all resources."
  type        = string
  default     = "eastus"
}

variable "secondary_location" {
  description = "Secondary Azure region used for geo-replication (SQL failover group)."
  type        = string
  default     = "westus2"
}

# ── Networking ────────────────────────────────────────────────
variable "vnet_address_space" {
  description = "CIDR block for the VNet."
  type        = string
  default     = "10.0.0.0/16"
}

variable "frontend_subnet_prefix" {
  description = "CIDR for the Application Gateway (public) subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "backend_subnet_prefix" {
  description = "CIDR for the VMSS (application) subnet."
  type        = string
  default     = "10.0.2.0/24"
}

variable "data_subnet_prefix" {
  description = "CIDR for the database / cache (isolated) subnet."
  type        = string
  default     = "10.0.3.0/24"
}

# ── Compute ───────────────────────────────────────────────────
variable "vm_sku" {
  description = "Azure VM SKU for VMSS instances."
  type        = string
  default     = "Standard_D2s_v3"
}

variable "vmss_min_instances" {
  description = "Minimum number of VMSS instances."
  type        = number
  default     = 2
}

variable "vmss_default_instances" {
  description = "Default (desired) number of VMSS instances."
  type        = number
  default     = 3
}

variable "vmss_max_instances" {
  description = "Maximum number of VMSS instances."
  type        = number
  default     = 6
}

variable "cpu_scale_out_threshold" {
  description = "CPU % that triggers a scale-out event."
  type        = number
  default     = 60
}

variable "cpu_scale_in_threshold" {
  description = "CPU % that triggers a scale-in event."
  type        = number
  default     = 30
}

variable "ssh_public_key_path" {
  description = "Local path to the SSH public key injected into VMSS instances."
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

# ── Storage / Database ────────────────────────────────────────
variable "sql_sku_name" {
  description = "Azure SQL Database SKU (e.g. GP_Gen5_2, BC_Gen5_4)."
  type        = string
  default     = "BC_Gen5_4"
}

variable "sql_max_size_gb" {
  description = "Maximum storage size for the Azure SQL Database in GB."
  type        = number
  default     = 100
}

variable "sql_admin_username" {
  description = "SQL Server administrator login name."
  type        = string
  default     = "sqladmin"
}

variable "redis_capacity" {
  description = "Azure Cache for Redis capacity (0-6 for C family, 1-4 for P family)."
  type        = number
  default     = 1
}

variable "storage_replication_type" {
  description = "Storage account replication: LRS | GRS | RAGRS | ZRS."
  type        = string
  default     = "GRS"
}

variable "backup_retention_days" {
  description = "Short-term backup retention days for Azure SQL (1–35)."
  type        = number
  default     = 7
}

# ── AAD / Identity ────────────────────────────────────────────
variable "aad_admin_username" {
  description = "Azure AD user or group to set as SQL AAD administrator."
  type        = string
}

variable "aad_admin_object_id" {
  description = "Object ID of the AAD admin user/group."
  type        = string
}

# ── Monitoring ────────────────────────────────────────────────
variable "alert_email" {
  description = "Email address that receives Azure Monitor alert notifications."
  type        = string
}

variable "log_retention_days" {
  description = "Number of days to retain logs in Log Analytics workspace."
  type        = number
  default     = 30
}

variable "cpu_alert_threshold" {
  description = "CPU % threshold that fires the high-CPU alert."
  type        = number
  default     = 80
}

# ── Tags ──────────────────────────────────────────────────────
variable "extra_tags" {
  description = "Additional tags merged onto every resource."
  type        = map(string)
  default     = {}
}

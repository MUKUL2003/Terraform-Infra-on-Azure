# ============================================================
# modules/compute — variables.tf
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

variable "backend_subnet_id" {
  description = "Subnet ID where VMSS NICs are attached."
  type        = string
}

variable "backend_pool_id" {
  description = "Application Gateway backend pool ID for VMSS registration."
  type        = string
}

variable "key_vault_id" {
  description = "Resource ID of the Key Vault — used to grant managed identity access."
  type        = string
}

variable "key_vault_uri" {
  description = "URI of the Key Vault — injected into VM cloud-init for secret retrieval."
  type        = string
}

variable "vm_sku" {
  description = "Azure VM SKU (e.g. Standard_D2s_v3)."
  type        = string
}

variable "vmss_min_instances" {
  description = "Minimum number of VMSS instances."
  type        = number
  default     = 2
}

variable "vmss_default_instances" {
  description = "Default desired instance count (autoscale starting point)."
  type        = number
  default     = 3
}

variable "vmss_max_instances" {
  description = "Maximum number of VMSS instances."
  type        = number
  default     = 6
}

variable "cpu_scale_out_threshold" {
  description = "CPU % that triggers scale-out."
  type        = number
  default     = 60
}

variable "cpu_scale_in_threshold" {
  description = "CPU % that triggers scale-in."
  type        = number
  default     = 30
}

variable "ssh_public_key_path" {
  description = "Filesystem path to the SSH public key."
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "disk_encryption_set_id" {
  description = "Resource ID of a Disk Encryption Set for OS disk CMK encryption (optional)."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags applied to every resource in this module."
  type        = map(string)
  default     = {}
}

# ============================================================
# modules/compute — outputs.tf
# ============================================================

output "vmss_id" {
  description = "Resource ID of the Virtual Machine Scale Set."
  value       = azurerm_linux_virtual_machine_scale_set.app.id
}

output "vmss_name" {
  description = "Name of the VMSS."
  value       = azurerm_linux_virtual_machine_scale_set.app.name
}

output "vmss_identity_principal_id" {
  description = "Principal ID of the user-assigned managed identity (use for RBAC assignments)."
  value       = azurerm_user_assigned_identity.app.principal_id
}

output "vmss_identity_client_id" {
  description = "Client ID of the user-assigned managed identity."
  value       = azurerm_user_assigned_identity.app.client_id
}

output "managed_identity_id" {
  description = "Full resource ID of the user-assigned managed identity."
  value       = azurerm_user_assigned_identity.app.id
}

output "autoscale_setting_id" {
  description = "Resource ID of the autoscale setting."
  value       = azurerm_monitor_autoscale_setting.app.id
}

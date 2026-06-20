# ============================================================
# Root — outputs.tf
# ============================================================

# ── Networking ────────────────────────────────────────────────
output "resource_group_name" {
  description = "Name of the main resource group."
  value       = module.networking.resource_group_name
}

output "vnet_id" {
  description = "Resource ID of the Virtual Network."
  value       = module.networking.vnet_id
}

output "frontend_subnet_id" {
  description = "Subnet ID for the Application Gateway tier."
  value       = module.networking.frontend_subnet_id
}

output "backend_subnet_id" {
  description = "Subnet ID for the VMSS application tier."
  value       = module.networking.backend_subnet_id
}

output "data_subnet_id" {
  description = "Subnet ID for the data tier (SQL, Redis)."
  value       = module.networking.data_subnet_id
}

output "appgw_public_ip" {
  description = "Public IP address of the Application Gateway (paste into DNS A record)."
  value       = module.networking.appgw_public_ip
}

output "nat_gateway_public_ip" {
  description = "Public IP used by private subnets for outbound internet traffic."
  value       = module.networking.nat_gateway_public_ip
}

# ── Compute ───────────────────────────────────────────────────
output "vmss_id" {
  description = "Resource ID of the Virtual Machine Scale Set."
  value       = module.compute.vmss_id
}

output "vmss_identity_principal_id" {
  description = "Principal ID of the VMSS managed identity (use for RBAC assignments)."
  value       = module.compute.vmss_identity_principal_id
}

# ── Storage / Database ────────────────────────────────────────
output "sql_server_fqdn" {
  description = "Fully qualified domain name of the Azure SQL Server."
  value       = module.storage.sql_server_fqdn
}

output "sql_database_name" {
  description = "Name of the Azure SQL Database."
  value       = module.storage.sql_database_name
}

output "sql_private_endpoint_ip" {
  description = "Private IP of the SQL private endpoint inside the VNet."
  value       = module.storage.sql_private_endpoint_ip
}

output "redis_hostname" {
  description = "Hostname of the Azure Cache for Redis instance."
  value       = module.storage.redis_hostname
}

output "redis_ssl_port" {
  description = "SSL port for the Redis cache."
  value       = module.storage.redis_ssl_port
}

output "redis_primary_key" {
  description = "Primary access key for Redis (sensitive)."
  value       = module.storage.redis_primary_key
  sensitive   = true
}

output "storage_account_name" {
  description = "Name of the Azure Storage Account."
  value       = module.storage.storage_account_name
}

output "storage_primary_endpoint" {
  description = "Primary blob service endpoint URL."
  value       = module.storage.storage_primary_endpoint
}

output "key_vault_uri" {
  description = "URI of the Azure Key Vault (used by apps to fetch secrets)."
  value       = module.storage.key_vault_uri
}

output "key_vault_id" {
  description = "Resource ID of the Azure Key Vault."
  value       = module.storage.key_vault_id
}

# ── Monitoring ────────────────────────────────────────────────
output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace."
  value       = module.monitoring.log_analytics_workspace_id
}

output "log_analytics_workspace_key" {
  description = "Primary shared key for the Log Analytics workspace (sensitive)."
  value       = module.monitoring.log_analytics_workspace_key
  sensitive   = true
}

output "action_group_id" {
  description = "Resource ID of the Azure Monitor Action Group."
  value       = module.monitoring.action_group_id
}

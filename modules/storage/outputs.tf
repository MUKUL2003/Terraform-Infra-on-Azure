# ============================================================
# modules/storage — outputs.tf
# ============================================================

# ── Azure SQL ─────────────────────────────────────────────────
output "sql_server_id" {
  description = "Resource ID of the Azure SQL Server."
  value       = azurerm_mssql_server.main.id
}

output "sql_server_fqdn" {
  description = "Fully qualified domain name of the SQL Server."
  value       = azurerm_mssql_server.main.fully_qualified_domain_name
}

output "sql_database_name" {
  description = "Name of the SQL Database."
  value       = azurerm_mssql_database.main.name
}

output "sql_database_id" {
  description = "Resource ID of the SQL Database."
  value       = azurerm_mssql_database.main.id
}

output "sql_private_endpoint_ip" {
  description = "Private IP address of the SQL private endpoint."
  value       = azurerm_private_endpoint.sql.private_service_connection[0].private_ip_address
}

# ── Azure Redis ───────────────────────────────────────────────
output "redis_id" {
  description = "Resource ID of the Azure Cache for Redis."
  value       = azurerm_redis_cache.main.id
}

output "redis_hostname" {
  description = "Hostname used to connect to the Redis cache."
  value       = azurerm_redis_cache.main.hostname
}

output "redis_ssl_port" {
  description = "SSL port for Redis connections."
  value       = azurerm_redis_cache.main.ssl_port
}

output "redis_primary_key" {
  description = "Primary access key for the Redis cache (sensitive)."
  value       = azurerm_redis_cache.main.primary_access_key
  sensitive   = true
}

output "redis_connection_string" {
  description = "Full Redis connection string (sensitive)."
  value       = "${azurerm_redis_cache.main.hostname}:${azurerm_redis_cache.main.ssl_port},password=${azurerm_redis_cache.main.primary_access_key},ssl=True,abortConnect=False"
  sensitive   = true
}

# ── Storage Account ───────────────────────────────────────────
output "storage_account_id" {
  description = "Resource ID of the Storage Account."
  value       = azurerm_storage_account.main.id
}

output "storage_account_name" {
  description = "Name of the Storage Account."
  value       = azurerm_storage_account.main.name
}

output "storage_primary_endpoint" {
  description = "Primary blob endpoint URL."
  value       = azurerm_storage_account.main.primary_blob_endpoint
}

output "storage_primary_access_key" {
  description = "Primary access key for the Storage Account (sensitive)."
  value       = azurerm_storage_account.main.primary_access_key
  sensitive   = true
}

# ── Key Vault ─────────────────────────────────────────────────
output "key_vault_id" {
  description = "Resource ID of the Azure Key Vault."
  value       = azurerm_key_vault.main.id
}

output "key_vault_uri" {
  description = "URI of the Key Vault — used by apps to fetch secrets."
  value       = azurerm_key_vault.main.vault_uri
}

output "key_vault_name" {
  description = "Name of the Key Vault."
  value       = azurerm_key_vault.main.name
}

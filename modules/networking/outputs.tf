# ============================================================
# modules/networking — outputs.tf
# ============================================================

output "resource_group_name" {
  description = "Name of the resource group created by this module."
  value       = azurerm_resource_group.main.name
}

output "resource_group_id" {
  description = "Resource ID of the resource group."
  value       = azurerm_resource_group.main.id
}

output "vnet_id" {
  description = "Resource ID of the Virtual Network."
  value       = azurerm_virtual_network.main.id
}

output "vnet_name" {
  description = "Name of the Virtual Network."
  value       = azurerm_virtual_network.main.name
}

output "frontend_subnet_id" {
  description = "Subnet ID for the Application Gateway (Tier 1)."
  value       = azurerm_subnet.frontend.id
}

output "backend_subnet_id" {
  description = "Subnet ID for VMSS instances (Tier 2)."
  value       = azurerm_subnet.backend.id
}

output "data_subnet_id" {
  description = "Subnet ID for databases and cache (Tier 3)."
  value       = azurerm_subnet.data.id
}

output "appgw_id" {
  description = "Resource ID of the Application Gateway."
  value       = azurerm_application_gateway.main.id
}

output "appgw_public_ip" {
  description = "Public IP address of the Application Gateway."
  value       = azurerm_public_ip.appgw.ip_address
}

output "backend_pool_id" {
  description = "Backend address pool ID used by VMSS to register instances."
  value       = tolist(azurerm_application_gateway.main.backend_address_pool)[0].id
}

output "nsg_backend_id" {
  description = "Resource ID of the backend NSG."
  value       = azurerm_network_security_group.backend.id
}

output "nat_gateway_id" {
  description = "Resource ID of the NAT Gateway."
  value       = azurerm_nat_gateway.main.id
}

output "nat_gateway_public_ip" {
  description = "Public IP used by private subnets for outbound traffic."
  value       = azurerm_public_ip.nat.ip_address
}

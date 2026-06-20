# ============================================================
# modules/monitoring — outputs.tf
# ============================================================

output "log_analytics_workspace_id" {
  description = "Resource ID of the Log Analytics workspace."
  value       = azurerm_log_analytics_workspace.main.id
}

output "log_analytics_workspace_key" {
  description = "Primary shared key for the Log Analytics workspace (sensitive)."
  value       = azurerm_log_analytics_workspace.main.primary_shared_key
  sensitive   = true
}

output "log_analytics_customer_id" {
  description = "Workspace ID (customer ID) used in Log Analytics queries."
  value       = azurerm_log_analytics_workspace.main.workspace_id
}

output "action_group_id" {
  description = "Resource ID of the Azure Monitor Action Group."
  value       = azurerm_monitor_action_group.main.id
}

output "cpu_alert_id" {
  description = "Resource ID of the high-CPU metric alert."
  value       = azurerm_monitor_metric_alert.cpu_high.id
}

output "appgw_alert_id" {
  description = "Resource ID of the Application Gateway unhealthy host alert."
  value       = azurerm_monitor_metric_alert.appgw_unhealthy_hosts.id
}

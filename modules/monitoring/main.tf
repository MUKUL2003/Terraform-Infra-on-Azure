# ============================================================
# modules/monitoring — main.tf
# ============================================================

resource "azurerm_log_analytics_workspace" "main" {
  name                = "log-${var.project_name}-${var.environment}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days
  tags                = var.tags
}

# ── Action Group ──────────────────────────────────────────────
resource "azurerm_monitor_action_group" "main" {
  name                = "ag-${var.project_name}-${var.environment}"
  resource_group_name = var.resource_group_name
  short_name          = substr("${var.project_name}${var.environment}", 0, 12)
  tags                = var.tags

  email_receiver {
    name                    = "oncall"
    email_address           = var.alert_email
    use_common_alert_schema = true
  }
}

# ── VMSS Diagnostic Settings ──────────────────────────────────
resource "azurerm_monitor_diagnostic_setting" "vmss" {
  name                       = "diag-vmss-${var.environment}"
  target_resource_id         = var.vmss_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}

# ── SQL Diagnostic Settings ───────────────────────────────────
resource "azurerm_monitor_diagnostic_setting" "sql" {
  name                       = "diag-sql-${var.environment}"
  target_resource_id         = var.sql_database_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  enabled_log {
    category = "SQLSecurityAuditEvents"
  }

  enabled_log {
    category = "SQLInsights"
  }

  metric {
    category = "Basic"
    enabled  = true
  }
}

# ── Application Gateway Diagnostic Settings ───────────────────
resource "azurerm_monitor_diagnostic_setting" "appgw" {
  name                       = "diag-appgw-${var.environment}"
  target_resource_id         = var.appgw_id
  log_analytics_workspace_id = azurerm_log_analytics_workspace.main.id

  enabled_log {
    category = "ApplicationGatewayAccessLog"
  }

  enabled_log {
    category = "ApplicationGatewayFirewallLog"
  }

  metric {
    category = "AllMetrics"
    enabled  = true
  }
}

# ── Metric Alerts ─────────────────────────────────────────────

# High CPU on VMSS
resource "azurerm_monitor_metric_alert" "cpu_high" {
  name                = "alert-cpu-high-${var.environment}"
  resource_group_name = var.resource_group_name
  scopes              = [var.vmss_id]
  description         = "VMSS average CPU exceeded ${var.cpu_alert_threshold}%"
  severity            = 2
  frequency           = "PT1M"
  window_size         = "PT5M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.Compute/virtualMachineScaleSets"
    metric_name      = "Percentage CPU"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = var.cpu_alert_threshold
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

# Application Gateway unhealthy backend hosts
resource "azurerm_monitor_metric_alert" "appgw_unhealthy_hosts" {
  name                = "alert-appgw-unhealthy-${var.environment}"
  resource_group_name = var.resource_group_name
  scopes              = [var.appgw_id]
  description         = "Application Gateway has unhealthy backend hosts"
  severity            = 1
  frequency           = "PT1M"
  window_size         = "PT5M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.Network/applicationGateways"
    metric_name      = "UnhealthyHostCount"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 0
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

# SQL DTU / vCore consumption
resource "azurerm_monitor_metric_alert" "sql_cpu_high" {
  name                = "alert-sql-cpu-${var.environment}"
  resource_group_name = var.resource_group_name
  scopes              = [var.sql_database_id]
  description         = "Azure SQL CPU > 85%"
  severity            = 2
  frequency           = "PT5M"
  window_size         = "PT15M"
  tags                = var.tags

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "cpu_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 85
  }

  action {
    action_group_id = azurerm_monitor_action_group.main.id
  }
}

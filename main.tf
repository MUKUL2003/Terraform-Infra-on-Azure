# ============================================================
# Root — main.tf
# ============================================================

# ── Data sources ──────────────────────────────────────────────
data "azurerm_client_config" "current" {}

# ── Local values ──────────────────────────────────────────────
locals {
  # Shared tags applied to every resource via module var.tags
  tags = merge(
    {
      Project     = var.project_name
      Environment = var.environment
      Location    = var.location
      ManagedBy   = "terraform"
    },
    var.extra_tags
  )
}

# ── Module: Networking ────────────────────────────────────────
module "networking" {
  source = "./modules/networking"

  project_name           = var.project_name
  environment            = var.environment
  location               = var.location
  vnet_address_space     = var.vnet_address_space
  frontend_subnet_prefix = var.frontend_subnet_prefix
  backend_subnet_prefix  = var.backend_subnet_prefix
  data_subnet_prefix     = var.data_subnet_prefix
  tags                   = local.tags
}

# ── Module: Storage ───────────────────────────────────────────
# Depends on networking outputs for subnet IDs and
# on compute for the managed identity principal ID.
module "storage" {
  source = "./modules/storage"

  project_name               = var.project_name
  environment                = var.environment
  location                   = var.location
  secondary_location         = var.secondary_location
  resource_group_name        = module.networking.resource_group_name
  backend_subnet_id          = module.networking.backend_subnet_id
  data_subnet_id             = module.networking.data_subnet_id
  sql_sku_name               = var.sql_sku_name
  sql_max_size_gb            = var.sql_max_size_gb
  sql_admin_username         = var.sql_admin_username
  aad_admin_username         = var.aad_admin_username
  aad_admin_object_id        = var.aad_admin_object_id
  backup_retention_days      = var.backup_retention_days
  redis_capacity             = var.redis_capacity
  storage_replication_type   = var.storage_replication_type
  vmss_identity_principal_id = module.compute.vmss_identity_principal_id
  tags                       = local.tags

  depends_on = [module.compute]
}

# ── Module: Compute ───────────────────────────────────────────
# Depends on networking for subnet and backend pool IDs.
# Key Vault ID/URI not available until storage runs, so
# storage depends_on compute — compute gets Key Vault values
# passed via a second apply or a pre-created vault.
module "compute" {
  source = "./modules/compute"

  project_name           = var.project_name
  environment            = var.environment
  location               = var.location
  resource_group_name    = module.networking.resource_group_name
  backend_subnet_id      = module.networking.backend_subnet_id
  backend_pool_id        = module.networking.backend_pool_id
  key_vault_id           = module.storage.key_vault_id
  key_vault_uri          = module.storage.key_vault_uri
  vm_sku                 = var.vm_sku
  vmss_min_instances     = var.vmss_min_instances
  vmss_default_instances = var.vmss_default_instances
  vmss_max_instances     = var.vmss_max_instances
  cpu_scale_out_threshold = var.cpu_scale_out_threshold
  cpu_scale_in_threshold  = var.cpu_scale_in_threshold
  ssh_public_key_path    = var.ssh_public_key_path
  tags                   = local.tags

  depends_on = [module.networking, module.storage]
}

# ── Module: Monitoring ────────────────────────────────────────
module "monitoring" {
  source = "./modules/monitoring"

  project_name        = var.project_name
  environment         = var.environment
  location            = var.location
  resource_group_name = module.networking.resource_group_name
  vmss_id             = module.compute.vmss_id
  sql_database_id     = module.storage.sql_database_id
  appgw_id            = module.networking.appgw_id
  alert_email         = var.alert_email
  log_retention_days  = var.log_retention_days
  cpu_alert_threshold = var.cpu_alert_threshold
  tags                = local.tags

  depends_on = [module.compute, module.storage, module.networking]
}

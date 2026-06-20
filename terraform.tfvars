# ============================================================
# Root — terraform.tfvars  (DEV environment)
# ============================================================
# Copy to terraform.tfvars.staging / terraform.tfvars.prod
# and adjust values per environment.
# Never commit secrets — use Azure Key Vault or CI/CD secrets.
# ============================================================

# ── General ──────────────────────────────────────────────────
project_name = "myapp"
environment  = "dev"
location     = "eastus"
secondary_location = "westus2"

# ── Networking ────────────────────────────────────────────────
vnet_address_space     = "10.0.0.0/16"
frontend_subnet_prefix = "10.0.1.0/24"
backend_subnet_prefix  = "10.0.2.0/24"
data_subnet_prefix     = "10.0.3.0/24"

# ── Compute ───────────────────────────────────────────────────
vm_sku                 = "Standard_D2s_v3"
vmss_min_instances     = 2
vmss_default_instances = 3
vmss_max_instances     = 6
cpu_scale_out_threshold = 60
cpu_scale_in_threshold  = 30
ssh_public_key_path    = "~/.ssh/id_rsa.pub"

# ── Storage / Database ────────────────────────────────────────
sql_sku_name             = "GP_Gen5_2"        # General Purpose for dev; use BC_Gen5_4 in prod
sql_max_size_gb          = 32
sql_admin_username       = "sqladmin"         # Password stored in Key Vault — never here
redis_capacity           = 1
storage_replication_type = "LRS"             # Use GRS in staging/prod
backup_retention_days    = 7

# ── AAD / Identity ────────────────────────────────────────────
# Replace with your real AAD object IDs
aad_admin_username  = "devteam@yourcompany.com"
aad_admin_object_id = "00000000-0000-0000-0000-000000000000"

# ── Monitoring ────────────────────────────────────────────────
alert_email         = "alerts-dev@yourcompany.com"
log_retention_days  = 30
cpu_alert_threshold = 80

# ── Extra tags ────────────────────────────────────────────────
extra_tags = {
  Owner      = "platform-team"
  CostCenter = "engineering"
  Repo       = "github.com/yourorg/infra"
}

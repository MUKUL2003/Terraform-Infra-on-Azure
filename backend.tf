# backend.tf
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "stterraformstate12345"
    container_name       = "tfstate"
    key                  = "prod/terraform.tfstate"
  }
}
# Terraform Playground - Outputs
# This file defines output values that will be displayed after terraform apply

# Resource Group Outputs
output "resource_group_name" {
  description = "The name of the created resource group"
  value       = azurerm_resource_group.playground.name
}

output "resource_group_location" {
  description = "The location of the created resource group"
  value       = azurerm_resource_group.playground.location
}

# Storage Account Outputs
output "storage_account_name" {
  description = "The name of the created storage account"
  value       = azurerm_storage_account.playground.name
}

output "storage_account_primary_endpoint" {
  description = "The primary endpoint URL for the storage account"
  value       = azurerm_storage_account.playground.primary_blob_endpoint
}

output "storage_account_primary_access_key" {
  description = "The primary access key for the storage account (sensitive)"
  value       = azurerm_storage_account.playground.primary_access_key
  sensitive   = true
}

# App Service Plan Outputs
output "app_service_plan_name" {
  description = "The name of the created App Service Plan"
  value       = azurerm_service_plan.playground.name
}

output "app_service_plan_sku" {
  description = "The SKU of the App Service Plan"
  value       = azurerm_service_plan.playground.sku_name
}

# App Service (Web App) Outputs
output "app_service_name" {
  description = "The name of the created App Service"
  value       = azurerm_linux_web_app.playground.name
}

output "app_service_default_hostname" {
  description = "The default hostname of the web app"
  value       = azurerm_linux_web_app.playground.default_hostname
}

output "app_service_url" {
  description = "The URL to access the web app"
  value       = "https://${azurerm_linux_web_app.playground.default_hostname}"
}

# Summary Output
output "deployment_summary" {
  description = "Summary of the deployed infrastructure"
  value = {
    resource_group    = azurerm_resource_group.playground.name
    location          = azurerm_resource_group.playground.location
    storage_account   = azurerm_storage_account.playground.name
    app_service_plan  = azurerm_service_plan.playground.name
    web_app_name      = azurerm_linux_web_app.playground.name
    web_app_url       = "https://${azurerm_linux_web_app.playground.default_hostname}"
  }
}

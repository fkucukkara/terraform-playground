# Terraform Playground - Main Configuration
# This file contains the main infrastructure resources for the MVP

# Configure the Azure Provider
terraform {
  required_version = ">= 1.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {
    # Enable features block (required for Azure provider 3.x)
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }
}

# Resource Group
# This is the container for all our Azure resources
resource "azurerm_resource_group" "playground" {
  name     = var.resource_group_name
  location = var.location

  tags = var.tags
}

# Storage Account
# A general-purpose storage account for demonstrating storage provisioning
resource "azurerm_storage_account" "playground" {
  name                     = var.storage_account_name
  resource_group_name      = azurerm_resource_group.playground.name
  location                 = azurerm_resource_group.playground.location
  account_tier             = var.storage_account_tier
  account_replication_type = var.storage_replication_type
  min_tls_version          = "TLS1_2"

  # Enable blob storage
  blob_properties {
    delete_retention_policy {
      days = 7
    }
  }

  tags = var.tags
}

# App Service Plan
# The hosting plan that defines the compute resources for the web app
resource "azurerm_service_plan" "playground" {
  name                = var.app_service_plan_name
  resource_group_name = azurerm_resource_group.playground.name
  location            = azurerm_resource_group.playground.location
  os_type             = var.app_service_os_type
  sku_name            = var.app_service_plan_sku

  tags = var.tags
}

# App Service (Web App)
# The web application that can host .NET applications
resource "azurerm_linux_web_app" "playground" {
  name                = var.app_service_name
  resource_group_name = azurerm_resource_group.playground.name
  location            = azurerm_resource_group.playground.location
  service_plan_id     = azurerm_service_plan.playground.id

  # Site configuration
  site_config {
    # Application stack - using .NET 8 for .NET architect showcase
    application_stack {
      dotnet_version = var.dotnet_version
    }

    # Always on to prevent cold starts (useful for production-like scenarios)
    always_on = false

    # Minimum TLS version
    minimum_tls_version = "1.2"
  }

  # App settings
  app_settings = {
    "WEBSITE_RUN_FROM_PACKAGE" = "1"
    "ENVIRONMENT"              = var.environment
  }

  # Connection strings (example - can be used for database connections later)
  # connection_string {
  #   name  = "DefaultConnection"
  #   type  = "SQLAzure"
  #   value = "connection-string-value"
  # }

  tags = var.tags
}

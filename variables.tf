# Terraform Playground - Variables
# This file defines all input variables for the infrastructure

# Resource Group Configuration
variable "resource_group_name" {
  description = "The name of the Azure Resource Group"
  type        = string
  default     = "rg-terraform-playground"
}

variable "location" {
  description = "The Azure region where resources will be created"
  type        = string
  default     = "West Europe"
  
  # Validation to ensure a valid Azure region is provided
  validation {
    condition     = can(regex("(?i)^[a-z0-9 -]+$", var.location))
    error_message = "Location must be a valid Azure region name."
  }
}

# Storage Account Configuration
variable "storage_account_name" {
  description = "The name of the storage account (must be globally unique, 3-24 chars, lowercase alphanumeric)"
  type        = string
  default     = "stterraformplayground"
  
  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Storage account name must be 3-24 characters, lowercase letters and numbers only, and globally unique."
  }
}

variable "storage_account_tier" {
  description = "The tier of the storage account (Standard or Premium)"
  type        = string
  default     = "Standard"
  
  validation {
    condition     = contains(["Standard", "Premium"], var.storage_account_tier)
    error_message = "Storage account tier must be either 'Standard' or 'Premium'."
  }
}

variable "storage_replication_type" {
  description = "The replication type for the storage account"
  type        = string
  default     = "LRS"
  
  validation {
    condition = contains([
      "LRS",   # Locally Redundant Storage (cheapest)
      "GRS",   # Geo-Redundant Storage
      "RAGRS", # Read-Access Geo-Redundant Storage
      "ZRS"    # Zone Redundant Storage
    ], var.storage_replication_type)
    error_message = "Storage replication type must be one of: LRS, GRS, RAGRS, ZRS."
  }
}

# App Service Plan Configuration
variable "app_service_plan_name" {
  description = "The name of the App Service Plan"
  type        = string
  default     = "asp-terraform-playground"
}

variable "app_service_plan_sku" {
  description = "The SKU for the App Service Plan (Basic tier for cost efficiency)"
  type        = string
  default     = "B1"
  
  # Common SKUs: F1 (Free), B1 (Basic), S1 (Standard), P1 (Premium)
  # B1 is a good balance for learning - low cost but not free tier limitations
}

variable "app_service_os_type" {
  description = "The operating system type for the App Service Plan"
  type        = string
  default     = "Linux"
  
  validation {
    condition     = contains(["Linux", "Windows"], var.app_service_os_type)
    error_message = "App Service OS type must be either 'Linux' or 'Windows'."
  }
}

# App Service (Web App) Configuration
variable "app_service_name" {
  description = "The name of the App Service (Web App) - must be globally unique"
  type        = string
  default     = "app-terraform-playground"
  
  validation {
    condition     = can(regex("^[a-z0-9-]{2,60}$", var.app_service_name))
    error_message = "App Service name must be 2-60 characters, lowercase letters, numbers, and hyphens only, and globally unique."
  }
}

variable "dotnet_version" {
  description = "The .NET version to use for the web app"
  type        = string
  default     = "8.0"
  
  validation {
    condition = contains([
      "3.1",
      "5.0",
      "6.0",
      "7.0",
      "8.0"
    ], var.dotnet_version)
    error_message = "Dotnet version must be one of: 3.1, 5.0, 6.0, 7.0, 8.0."
  }
}

variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

# Tags
variable "tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default = {
    Project     = "Terraform-Playground"
    Environment = "Development"
    ManagedBy   = "Terraform"
    Purpose     = "Educational"
  }
}

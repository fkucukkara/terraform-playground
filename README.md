# Terraform Playground

An educational Terraform project demonstrating Infrastructure as Code (IaC) fundamentals with Azure resources. This project is designed for .NET architects and developers who are new to Terraform.

## 📋 Overview

This playground project creates a minimal viable infrastructure on Azure using Terraform, including:
- **Resource Group** - Container for all resources
- **Storage Account** - General-purpose Azure storage
- **App Service Plan** - Hosting plan for web applications
- **App Service (Web App)** - Web application host (configured for .NET)

## 🎯 Learning Objectives

By working through this project, you will learn:
- Terraform syntax and file structure
- Azure provider configuration
- Resource creation and management
- Variable usage and validation
- Output values
- Infrastructure lifecycle management (plan, apply, destroy)

## 📁 Project Structure

```
terraform-playground/
├── main.tf                 # Main resource definitions
├── variables.tf            # Input variable definitions
├── outputs.tf              # Output value definitions
├── terraform.tfvars.example # Example variable values
├── .gitignore             # Git ignore rules
├── README.md              # This file
└── PRD.md                 # Product Requirements Document
```

## 🚀 Prerequisites

Before you begin, ensure you have the following installed and configured:

1. **Terraform** (>= 1.0)
   - Download from [terraform.io/downloads](https://www.terraform.io/downloads)
   - **Windows Installation Options:**
     - **Option 1 (Recommended)**: Use Windows Package Manager (winget) - built into Windows 10/11:
       ```powershell
       winget install -e --id HashiCorp.Terraform
       ```
     - **Option 2**: Download the Windows 64-bit ZIP from [terraform.io/downloads](https://www.terraform.io/downloads), extract, and add to PATH
     - **Option 3**: If you have Chocolatey installed: `choco install terraform`
   - Verify installation: `terraform version`

2. **Azure CLI**
   - **Windows Installation Options:**
     - **Option 1 (Recommended)**: Use Windows Package Manager (winget):
       ```powershell
       winget install -e --id Microsoft.AzureCLI
       ```
     - **Option 2**: Download the MSI installer from [docs.microsoft.com/cli/azure](https://docs.microsoft.com/cli/azure/install-azure-cli)
   - Verify installation: `az --version`

3. **Azure Subscription**
   - An active Azure subscription with contributor permissions
   - Verify access: `az account show`

4. **Git** (optional, for version control)
   - **Windows Installation Options:**
     - **Option 1 (Recommended)**: Use Windows Package Manager (winget):
       ```powershell
       winget install -e --id Git.Git
       ```
     - **Option 2**: Download Git for Windows from [git-scm.com](https://git-scm.com/downloads)
   - Verify installation: `git --version`

### Windows-Specific Notes

- **PowerShell**: All commands in this guide work in PowerShell (5.1 or 7+). If using Command Prompt (CMD), some commands may differ.
- **Terminal**: You can use PowerShell, Windows Terminal, or VS Code integrated terminal.
- **Path Separators**: Terraform uses forward slashes (`/`) in configuration files, which work fine on Windows.
- **Windows Package Manager (winget)**: Built into Windows 10 (version 1809+) and Windows 11. If `winget` command is not recognized, you can:
  - Update Windows to the latest version, or
  - Install winget from the [Microsoft Store](https://aka.ms/getwinget), or
  - Use the manual download options provided for each tool

## 🔧 Setup Instructions

### Step 1: Authenticate with Azure

Login to Azure using the Azure CLI:

**PowerShell/CMD:**
```powershell
az login
```

This will open your default web browser for authentication. After successful login, you'll see your subscription information.

Select your subscription (if you have multiple):

```powershell
# List all subscriptions
az account list --output table

# Set the active subscription (replace with your subscription name or ID)
az account set --subscription "Your-Subscription-Name-or-ID"

# Verify the current subscription
az account show
```

### Step 2: Configure Variables

1. Copy the example variables file:
   
   **Windows (PowerShell):**
   ```powershell
   Copy-Item terraform.tfvars.example terraform.tfvars
   ```
   
   **Windows (CMD):**
   ```cmd
   copy terraform.tfvars.example terraform.tfvars
   ```
   
   **Linux/Mac:**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` using your preferred editor (VS Code, Notepad++, etc.) and customize the values:
   - **IMPORTANT**: Change `storage_account_name` to something globally unique (lowercase, 3-24 chars, alphanumeric only)
   - **IMPORTANT**: Change `app_service_name` to something globally unique (lowercase, 2-60 chars, alphanumeric and hyphens)
   - Adjust `location` if you prefer a different Azure region (e.g., "East US", "West US 2")
   - Modify other values as needed

### Step 3: Initialize Terraform

Initialize Terraform to download the Azure provider. Open PowerShell or your terminal in the project directory:

**PowerShell/CMD:**
```powershell
terraform init
```

This will:
- Download the Azure provider plugin
- Create a `.terraform` directory (already in .gitignore)
- Create a `.terraform.lock.hcl` file (lock file for provider versions)

**Note**: If you're behind a corporate proxy, you may need to set proxy environment variables.

### Step 4: Review the Execution Plan

Preview what Terraform will create:

**PowerShell/CMD:**
```powershell
terraform plan
```

Review the output carefully. It should show:
- 1 resource group
- 1 storage account
- 1 app service plan
- 1 app service (web app)

**Tip**: The plan output uses color coding. If colors don't display properly in your terminal, you can use `terraform plan -no-color`.

### Step 5: Apply the Configuration

Create the infrastructure:

**PowerShell/CMD:**
```powershell
terraform apply
```

Terraform will:
1. Show you the execution plan again
2. Ask for confirmation (type `yes` and press Enter)
3. Create all the resources in Azure (this may take 5-10 minutes)
4. Display the output values

**Note**: This will create billable Azure resources. See [Cost Management](#-cost-management) below.

**Alternative**: To skip the confirmation prompt, use `terraform apply -auto-approve` (use with caution).

### Step 6: Verify Resources

After successful deployment:

1. Check the outputs displayed by Terraform
2. Visit the Azure Portal: [portal.azure.com](https://portal.azure.com)
3. Navigate to your Resource Group to see all created resources
4. Try accessing the web app URL from the outputs

## 🗑️ Cleanup

To avoid ongoing costs, destroy the infrastructure when you're done:

**PowerShell/CMD:**
```powershell
terraform destroy
```

This will:
1. Show you what will be destroyed
2. Ask for confirmation (type `yes` and press Enter)
3. Delete all resources created by Terraform

**Note**: This action cannot be undone. Make sure you don't need these resources before destroying them.

**Alternative**: To skip the confirmation prompt, use `terraform destroy -auto-approve` (use with caution).

## 💰 Cost Management

### Estimated Monthly Costs (Basic Tier)

- **Resource Group**: Free
- **Storage Account (Standard LRS)**: ~$0.0184/GB/month (first 50GB free)
- **App Service Plan (B1 - Basic)**: ~$13/month
- **App Service**: Included in App Service Plan

**Total**: Approximately **$13-15/month** if running continuously.

### Cost-Saving Tips

1. **Use Free Tier**: Change `app_service_plan_sku` to `"F1"` in `terraform.tfvars` (has limitations)
2. **Destroy When Not in Use**: Run `terraform destroy` when not actively learning
3. **Set Up Budget Alerts**: Configure Azure budget alerts in the Azure Portal
4. **Use Development/Test Subscriptions**: If available, use Azure Dev/Test subscriptions for discounts

## 📚 Understanding the Code

### main.tf
Contains the actual resource definitions. Each `resource` block creates an Azure resource.

### variables.tf
Defines all configurable inputs with:
- Descriptions
- Type constraints
- Default values
- Validation rules

### outputs.tf
Defines values that will be displayed after `terraform apply`, such as:
- Resource names
- URLs
- Connection strings (marked as sensitive)

### terraform.tfvars
Your local configuration file (not committed to Git). Contains actual values for variables.

## 🔍 Common Commands

All commands work in PowerShell, CMD, or any terminal on Windows:

```powershell
# Initialize Terraform
terraform init

# Validate configuration (checks syntax and configuration)
terraform validate

# Format code (ensures consistent formatting)
terraform fmt

# Format and validate all files recursively
terraform fmt -recursive

# Show execution plan
terraform plan

# Apply changes
terraform apply

# Show current state
terraform show

# List resources in state
terraform state list

# Show specific resource details
terraform state show azurerm_resource_group.playground

# Destroy infrastructure
terraform destroy

# Refresh state (sync with actual Azure resources)
terraform refresh
```

## 🐛 Troubleshooting

### Error: Storage account name already exists
**Solution**: Storage account names must be globally unique. Change `storage_account_name` in `terraform.tfvars` to something unique.

### Error: App Service name already exists
**Solution**: App Service names must be globally unique. Change `app_service_name` in `terraform.tfvars` to something unique.

### Error: Not authenticated with Azure
**Solution**: Run `az login` and verify with `az account show`.

### Error: Insufficient permissions
**Solution**: Ensure your Azure account has Contributor role on the subscription.

### Error: Provider version mismatch
**Solution**: Run `terraform init -upgrade` to update providers.

### Error: PowerShell execution policy restrictions
**Solution**: If you encounter execution policy errors, run PowerShell as Administrator and set: `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`

### Error: Path too long on Windows
**Solution**: Enable long path support in Windows or move the project to a shorter path (e.g., `C:\tf\playground`).

## 📖 Additional Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Terraform Azure Examples](https://github.com/hashicorp/terraform-provider-azurerm/tree/main/examples)
- [Azure Pricing Calculator](https://azure.microsoft.com/pricing/calculator/)

## 🤝 Contributing

This is an educational project. Feel free to:
- Fork and experiment
- Add improvements
- Share your learnings

## 📝 License

This project is for educational purposes. Use at your own discretion.

## ⚠️ Important Notes

- **Never commit `terraform.tfvars`** - It may contain sensitive information
- **Always review `terraform plan`** before applying
- **Destroy resources when done** to avoid unnecessary costs
- **This is a learning project** - Not production-ready code

---

**Happy Learning! 🚀**

For questions or issues, refer to the [Terraform documentation](https://www.terraform.io/docs) or [Azure documentation](https://docs.microsoft.com/azure/).

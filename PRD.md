# Product Requirements Document (PRD)
## Terraform Playground - Educational MVP Project

### 1. Project Overview

**Project Name:** Terraform Playground  
**Version:** 1.0 (MVP)  
**Purpose:** Educational showcase project to learn and demonstrate Terraform fundamentals with Azure infrastructure  
**Target Audience:** .NET architects and developers new to Infrastructure as Code (IaC)  
**Repository:** GitHub public repository for educational purposes

### 2. Goals and Objectives

#### Primary Goals
- Learn Terraform syntax, structure, and best practices
- Demonstrate Infrastructure as Code (IaC) concepts
- Create a working Azure infrastructure using Terraform
- Build a foundation for future Terraform projects
- Document the learning journey for reference

#### Learning Objectives
- Understand Terraform configuration files (.tf)
- Learn about Terraform providers (Azure)
- Practice resource creation and management
- Understand state management
- Learn about variables, outputs, and modules
- Practice infrastructure lifecycle (plan, apply, destroy)

### 3. Scope - MVP Features

#### 3.1 Core Infrastructure Components

**Resource Group**
- Create a dedicated Azure Resource Group for the playground
- Use naming conventions and tags for organization

**Storage Account**
- Create a basic Azure Storage Account
- Configure appropriate tier and replication settings
- Demonstrate storage account properties

**App Service Plan & Web App**
- Create an Azure App Service Plan (Basic tier for cost efficiency)
- Create an Azure Web App (can host a simple .NET application)
- Configure basic app settings
- Demonstrate connection strings and application settings

**Virtual Network (Optional - if time permits)**
- Create a basic VNet with one subnet
- Demonstrate network configuration

#### 3.2 Terraform Configuration Structure

**File Organization**
```
terraform-playground/
├── main.tf          # Main resource definitions
├── variables.tf     # Input variables
├── outputs.tf       # Output values
├── terraform.tfvars # Variable values (gitignored)
├── .gitignore       # Ignore sensitive files
└── README.md        # Documentation
```

**Configuration Features**
- Use variables for configurable values (resource names, locations, etc.)
- Define outputs for important resource information
- Apply consistent naming conventions
- Use tags for resource organization
- Include comments for educational purposes

### 4. Technical Requirements

#### 4.1 Prerequisites
- Azure subscription with contributor permissions
- Terraform CLI installed locally
- Azure CLI installed and authenticated
- Git for version control
- Text editor/IDE (VS Code recommended)

#### 4.2 Azure Resources to Create

| Resource Type | Purpose | Tier/Size |
|--------------|---------|-----------|
| Resource Group | Container for all resources | N/A |
| Storage Account | Demonstrate storage provisioning | Standard LRS |
| App Service Plan | Hosting plan for web app | Basic B1 (Linux) |
| App Service | Web application host | Basic tier |

#### 4.3 Terraform Version
- Minimum Terraform version: 1.0+
- Azure Provider version: Latest stable (3.x)

### 5. Success Criteria

#### MVP Success Metrics
- ✅ All Terraform files are properly structured and organized
- ✅ Infrastructure can be created with `terraform apply`
- ✅ All resources are successfully provisioned in Azure
- ✅ Infrastructure can be destroyed with `terraform destroy`
- ✅ Variables are used for configurable values
- ✅ Outputs provide useful information after apply
- ✅ Code is documented with comments
- ✅ Repository includes README with setup instructions
- ✅ .gitignore properly excludes sensitive files

### 6. Out of Scope (Future Enhancements)

The following features are explicitly **NOT** part of the MVP but can be added later:

- Multi-environment support (dev/staging/prod)
- Terraform modules
- Remote state backend (Azure Storage)
- Advanced networking (NSGs, load balancers)
- Database resources (SQL Database, Cosmos DB)
- CI/CD integration
- Terraform Cloud/Enterprise features
- Advanced security (Key Vault, Managed Identity)
- Monitoring and logging setup

### 7. Constraints and Considerations

#### Cost Management
- Use Basic/Free tier resources where possible
- Include instructions for resource cleanup
- Add cost estimation in documentation

#### Security
- Never commit Azure credentials or secrets
- Use Azure CLI authentication
- Document security best practices

#### Educational Focus
- Code should be well-commented
- README should include step-by-step instructions
- Include common troubleshooting scenarios

### 8. Deliverables

1. **Terraform Configuration Files**
   - Complete, working Terraform code
   - Properly organized file structure

2. **Documentation**
   - README.md with setup and usage instructions
   - Inline code comments explaining concepts
   - Architecture diagram (optional but recommended)

3. **Repository Setup**
   - Proper .gitignore configuration
   - Initial commit with all files
   - Clear commit messages

### 9. Timeline

**Phase 1: Setup (Day 1)**
- Create repository structure
- Set up Terraform configuration files
- Configure Azure authentication

**Phase 2: Core Resources (Day 2-3)**
- Implement Resource Group
- Implement Storage Account
- Implement App Service Plan and Web App

**Phase 3: Polish (Day 4)**
- Add variables and outputs
- Write documentation
- Test create and destroy workflows
- Final review and cleanup

### 10. Risk Mitigation

| Risk | Mitigation |
|------|------------|
| Accidental costs in Azure | Use Basic tier, set up budget alerts, document cleanup |
| State file conflicts | Use local state for MVP, document remote state for future |
| Authentication issues | Document Azure CLI setup clearly |
| Resource naming conflicts | Use unique naming convention with timestamps/randomness |

### 11. Next Steps

1. Review and approve this PRD
2. Set up local development environment
3. Create GitHub repository
4. Begin Phase 1 implementation

---

**Document Version:** 1.0  
**Last Updated:** [Current Date]  
**Status:** Draft - Pending Review

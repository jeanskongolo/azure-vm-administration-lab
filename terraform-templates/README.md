# Azure Infrastructure as Code (Terraform)

## Project Overview
This hands-on project demonstrates the deployment, management, troubleshooting, and recovery of Azure infrastructure using Terraform.

## Technologies Used
- Microsoft Azure
- Terraform
- AzureRM Provider
- Azure Cloud Shell
- PowerShell
- Azure CLI
- Azure Files
- GitHub

## Lab Objectives
- Configure Terraform for Azure infrastructure deployment.
- Deploy an Azure Network Security Group (NSG).
- Validate Terraform configuration files.
- Manage and recover Terraform state.
- Configure persistent Cloud Shell storage.
- Verify infrastructure consistency.
- Protect sensitive Terraform files from public exposure.

## Infrastructure Configuration

| Resource | Configuration |
|---|---|
| Resource Group | Practice-skills |
| Network Security Group | NSG-TERRAFORM-LAB |
| Region | East US 2 |
| Environment | Lab |
| Management Tool | Terraform |

## Implementation

1. Configured the AzureRM provider.
2. Initialized Terraform using `terraform init`.
3. Validated the configuration using `terraform validate`.
4. Generated a deployment plan using `terraform plan`.
5. Deployed the Network Security Group using `terraform apply`.
6. Verified successful deployment using Azure CLI.
7. Inspected Terraform state using `terraform state list` and `terraform state show`.

## Troubleshooting and State Recovery

The original Terraform configuration and state files were lost after an ephemeral Azure Cloud Shell session ended.

To resolve this issue:

- Verified that the deployed NSG still existed in Azure.
- Identified storage firewall restrictions as a likely cause of the Cloud Shell mounting failure.
- Created a dedicated storage account and Azure file share.
- Successfully mounted persistent Cloud Shell storage.
- Recreated the Terraform configuration.
- Imported the existing NSG using `terraform import`.
- Verified infrastructure consistency using `terraform plan`.

## Final Results

- Terraform initialization: Successful.
- Configuration validation: Successful.
- Azure NSG deployment: Successful.
- Persistent storage configuration: Successful.
- Terraform state recovery: Successful.
- Infrastructure consistency: No changes detected.

## Security Best Practices

- Excluded Terraform state files from GitHub.
- Excluded sensitive variable files and saved execution plans.
- Maintained the Terraform provider dependency lock file.
- Sanitized screenshots to protect subscription IDs and sensitive network information.

## Repository Files

- `main.tf` - Azure infrastructure configuration.
- `.gitignore` - Terraform security exclusions.
- `.terraform.lock.hcl` - Provider dependency lock file.

## Skills Demonstrated

- Infrastructure as Code (IaC)
- Azure resource provisioning
- Terraform state management
- Infrastructure troubleshooting
- Azure storage and networking
- Configuration management
- Cloud security best practices
- GitHub version control

## Lessons Learned

Persistent storage is essential for maintaining Terraform configuration and state files across Cloud Shell sessions. Existing Azure resources can be imported into Terraform state without redeploying them.

## Lab Limitations

Live network traffic filtering was not tested. Terraform state was stored in persistent Cloud Shell storage rather than a dedicated Azure Blob remote backend.

## Project Status

Completed successfully as a hands-on Azure infrastructure administration lab.


## Lab Screenshots and Evidence

### 1. Terraform Initialization
![Terraform Initialization](Azure-Terraform-Initialization-Success.png)

### 2. Configuration Validation
![Configuration Validation](Azure-Terraform-Configuration-Validation.png)

### 3. NSG Configuration
![NSG Configuration](Azure-Terraform-NSG-Configuration.png)

### 4. Terraform Deployment Plan
![Deployment Plan](Azure-Terraform-Deployment-Plan-Success.png)

### 5. Successful Deployment
![Deployment Success](Azure-Terraform-Deployment-Success.png)

### 6. Azure Resource Verification
![Resource Verification](Azure-Terraform-NSG-Resource-Verification.png)

### 7. Storage Network Troubleshooting
![Storage Network Rules](Azure-CloudShell-Storage-Network-Rules.png)

### 8. Persistent Cloud Shell Storage
![Persistent Storage](Azure-CloudShell-Persistent-Storage-Verified.png)

### 9. Terraform State Recovery
![State Import](Azure-Terraform-State-Import-Success.png)

### 10. Final State Verification
![State Verification](Azure-Terraform-Final-State-Verification.png)

### 11. Infrastructure Consistency
![No Changes](Azure-Terraform-Recovery-No-Changes.png)

### 12. GitHub Security Exclusions
![GitIgnore Verification](Azure-Terraform-GitIgnore-Verification.png)

# Azure Virtual Machine Deployment & Administration

## Project Overview
This hands-on Azure Administrator project documents the deployment, configuration, security, and troubleshooting of a Windows virtual machine in Microsoft Azure.

## Technologies Used
- Microsoft Azure Portal
- Azure Virtual Machines
- Azure Resource Groups
- Azure Network Security Groups (NSGs)
- Remote Desktop Protocol (RDP)
- Windows PowerShell

## Lab Environment

| Component | Configuration |
|---|---|
| Resource Group | RG-AZ104-LAB |
| Azure Region | East US 2 |
| Virtual Machine | Windows VM |
| VM Size | Standard_B2s |
| Remote Access | RDP |

## Hands-on Implementation

### 1. Azure VM Deployment
- Created Azure resource group RG-AZ104-LAB.
- Deployed a Windows virtual machine.
- Resolved VM image security compatibility issues.
- Selected an available VM size.
- 
## Azure VM Deployment Screenshot

This screenshot shows my Windows Server 2022 virtual machine running in Microsoft Azure.

![Azure VM Deployment](AZ104-WDS-1.png)

### 2. Azure Networking and Security
- Configured Network Security Group rules.
- Restricted RDP access to an authorized source IP.
- Verified successful Remote Desktop connectivity.

### 3. Windows Administration
- Connected to the Azure Windows VM.
- Used PowerShell for administration.
- Investigated Windows services and processes.
- Checked network connectivity and RDP service information.

## Troubleshooting Experience
- VM image and security type compatibility
- VM size availability restrictions
- RDP connection troubleshooting
- Windows Remote Desktop Services investigation
- Network connectivity verification
## Azure Network Security Group Configuration

Configured an Azure Network Security Group (NSG)
to secure remote access to a Windows Server 2022 VM.

### Security Configuration
- RDP Protocol: TCP
- RDP Port: 3389
- Rule Priority: 1010
- Source: Restricted to one authorized IP address
- Default inbound policy: Deny

### Screenshot
![Azure NSG Security Configuration](NETWSET.png)

## Skills Demonstrated
Azure Administration | Virtual Machines | Azure Networking | Network Security Groups | PowerShell | Windows Administration | Troubleshooting

## Next Steps
- Add sanitized lab screenshots.
- Document verified PowerShell commands.
- Continue AZ-104 hands-on experiance.
- Expand the project with Azure monitoring and automation.

## Security
This repository is intended to contain no passwords, credentials, private keys, or sensitive connection details.


## 4. Azure Network Routing and Troubleshooting

### Project Objective
Implemented and validated custom network routing in Microsoft Azure using User Defined Routes (UDRs), subnet associations, and Azure Network Watcher.

### Lab Environment

| Component | Configuration |
|---|---|
| Azure Region | East US 2 |
| Resource Group | Practice-skills |
| Virtual Machine | AZ104-WINDOWS-01 |
| Virtual Network | vnet-eastus2-1 |
| Subnet | snet-eastus2-1 |
| Subnet Address Range | 172.16.0.0/24 |
| Route Table | RT-AZ104-LAB |

### Hands-on Implementation

- Inspected Azure default system routes.
- Analyzed longest prefix match routing behavior.
- Created and deployed a custom Azure route table.
- Configured a User Defined Route (UDR).
- Associated the route table with an existing subnet.
- Verified active routes through the network interface.
- Performed network diagnostics using Azure Network Watcher.
- Dissociated the subnet and removed the test route table.

### Custom Route Configuration

| Parameter | Value |
|---|---|
| Route Name | Block-Test-Network |
| Destination | 192.0.2.0/24 |
| Next Hop Type | None |
| Route State | Active |

### Network Watcher Diagnostic Results

| Test Parameter | Result |
|---|---|
| Source IP | 172.16.0.4 |
| Destination IP | 192.0.2.10 |
| Next Hop Type | None |
| Diagnostic Status | Successful |

The diagnostic confirmed that Azure selected the custom route to drop traffic destined for the reserved test network.

### Skills Demonstrated

- Azure Network Administration
- Azure Route Tables
- User Defined Routes (UDR)
- Virtual Networks and Subnets
- CIDR Addressing
- Longest Prefix Match
- Effective Route Analysis
- Azure Network Watcher
- Network Troubleshooting
- Azure Resource Lifecycle Management

### Project Outcome

Successfully implemented, validated, and removed a custom Azure routing configuration in a hands-on lab environment, demonstrating practical network administration and troubleshooting skills aligned with AZ-104.

### Network Watcher Verification Screenshot

The following screenshot confirms that Azure selected the custom route with a Next Hop type of None.

![Azure Network Watcher Next Hop Verification](Azure-Next-Hop-Verification.png)


---

## 5. Azure Network Security and IP Flow Verification

### Project Objective

Validated Azure Network Security Group (NSG) rules using Azure Network Watcher IP Flow Verify to analyze authorized and unauthorized network traffic in a hands-on Azure lab environment.

### Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Azure Region | East US 2 |
| Virtual Machine | AZ104-WINDOWS-01 |
| Operating System | Windows |
| Virtual Network | vnet-eastus2-1 |
| Subnet | snet-eastus2-1 |
| Private IP Address | 172.16.0.4 |
| Network Security Group | AZ104-WINDOWS-01-nsg |
| Protocol | TCP |
| RDP Port | 3389 |

### Hands-on Implementation

- Verified virtual machine operational status.
- Verified Azure VM Agent readiness.
- Inspected inbound and outbound NSG security rules.
- Analyzed NSG rule priorities and access permissions.
- Verified RDP access restricted to an authorized source IP address.
- Configured Azure Network Watcher IP Flow Verify.
- Tested authorized and unauthorized inbound traffic.
- Analyzed outbound internet traffic permissions.
- Identified matching security rules without modifying the existing NSG configuration.

### Network Security Verification Results

| Test Scenario | Result | Matching Security Rule |
|---|---|---|
| Authorized inbound RDP traffic | Access Allowed | TCP_3389 |
| Outbound internet traffic | Access Allowed | AllowInternetOutBound |
| Unauthorized inbound RDP traffic | Access Denied | DenyAllInBound |

### Troubleshooting Experience

Identified an incorrect traffic direction during IP flow verification. Corrected the direction from outbound to inbound and successfully verified that unauthorized inbound RDP traffic was denied.

### Skills Demonstrated

- Microsoft Azure Administration
- Azure Network Watcher
- IP Flow Verification
- Network Security Groups (NSGs)
- Inbound and Outbound Traffic Analysis
- TCP/IP Networking
- CIDR Addressing
- Network Access Control
- NSG Rule Priority Analysis
- Remote Desktop Protocol (RDP)
- Cloud Network Security
- Network Troubleshooting

### Project Outcome

Successfully validated Azure network security rules using IP Flow Verify. Confirmed that authorized RDP traffic was permitted and unauthorized inbound traffic was denied, demonstrating practical Azure network administration and security troubleshooting skills aligned with AZ-104.

The diagnostic results validated security rule decisions rather than end-to-end network connectivity.


### Azure Network Watcher Diagnostic Screenshots

#### Test 1: Authorized Inbound RDP Traffic

Verified that authorized inbound TCP traffic on port 3389 was permitted by the TCP_3389 security rule.

![Authorized RDP Traffic](ip-flow-allowed.png)

#### Test 2: Outbound Internet Traffic

Verified that outbound traffic was permitted by the AllowInternetOutBound security rule.

![Outbound Internet Traffic](ip-flow-outbound.png)

#### Test 3: Unauthorized Inbound Traffic

Verified that unauthorized inbound RDP traffic was blocked by the DenyAllInBound security rule.

![Unauthorized Inbound Traffic](ip-flow-denied.png)

## Azure Monitor and CPU Alert Management

### Hands-on Implementation

- Configured Azure Monitor for Windows virtual machine performance monitoring.
- Created a CPU metric alert with an 80% threshold.
- Configured a 5-minute evaluation period.
- Created an action group for email notifications.
- Verified email delivery and tested the action group.
- Simulated high CPU utilization using PowerShell.
- Successfully triggered a Severity 2 warning alert.
- Verified automatic alert resolution after CPU utilization returned to normal.

### Lab Results

- CPU utilization reached 99.61%.
- High CPU alert successfully triggered.
- Alert email notification successfully received.
- Automatic alert resolution successfully verified.

### CPU Performance Monitoring Screenshot

![Azure CPU Monitoring](./azure-cpu-metrics..png)

## Azure Policy and Governance - Lab 16

### Project Overview

Implemented Azure Policy to evaluate resource location compliance and demonstrate cloud governance within an Azure environment.

### Lab Configuration

| Configuration | Value |
|---|---|
| Resource Group | Practice-skills |
| Policy Definition | Allowed locations |
| Policy Assignment | AZ104-Allowed-Locations-Policy |
| Approved Region | East US 2 |
| Policy Effect | Audit |
| Enforcement Mode | DoNotEnforce |
| Virtual Machine | AZ104-WINDOWS-01 |

### Hands-on Implementation

- Reviewed built-in Azure Policy definitions.
- Created a resource group-level policy assignment.
- Configured East US 2 as the approved deployment region.
- Configured Audit mode with non-enforcement.
- Reviewed policy assignment parameters.
- Evaluated resource compliance.
- Verified individual virtual machine compliance.

### Compliance Results

| Metric | Result |
|---|---|
| Evaluated Resources | 15 |
| Compliant Resources | 15 |
| Non-compliant Resources | 0 |
| Overall Policy Compliance | 100% |
| Virtual Machine Compliance | Compliant |

### Skills Demonstrated

- Azure Policy Administration
- Azure Governance
- Resource Compliance Monitoring
- Policy Assignment and Scope Management
- Policy Effects and Enforcement Modes
- Cloud Infrastructure Compliance

### Virtual Machine Compliance Evidence

![Azure VM Policy Compliance](AZ104-Lab16-VM-Compliance.png)

### Project Outcome

Successfully implemented and validated an Azure Policy assignment in a hands-on lab environment, achieving 100% compliance across 15 evaluated resources. Demonstrated practical Azure governance and compliance administration skills aligned with AZ-104.

The policy was configured for compliance evaluation without blocking resource deployments.

## Azure Resource Locks and Governance

### Project Objective

Implement Azure resource protection using management locks to prevent accidental deletion of cloud infrastructure.

### Lab Configuration

| Configuration | Value |
|---|---|
| Resource Group | Practice-skills |
| Lock Name | AZ104-Delete-Protection |
| Lock Type | Delete (CanNotDelete) |
| Lock Scope | Resource Group |
| Virtual Machine | AZ104-WINDOWS-01 |

### Hands-on Implementation

- Created a Delete lock at the resource group level.
- Verified automatic lock inheritance by the Windows virtual machine.
- Reviewed inherited lock restrictions.
- Verified successful lock creation through Azure Activity Log.
- Documented Azure resource protection and governance.

### Resource Group Lock

![Resource Group Lock](AZ104-Lab17-Resource-Group-Lock.png)

### Virtual Machine Lock Inheritance

![VM Inherited Lock](AZ104-Lab17-VM-Inherited-Lock.png)

### Activity Log Verification

![Lock Activity Log](AZ104-Lab17-Lock-ActivityLog.png)

### Skills Demonstrated

- Azure Resource Lock Management
- Azure Governance
- Resource Protection
- Lock Scope and Inheritance
- Azure Activity Log Monitoring
- Cloud Infrastructure Administration

### Project Outcome

Successfully configured and verified Azure resource locks in a hands-on lab environment. Confirmed resource group lock inheritance and validated successful lock creation through Azure Activity Log.

The Delete lock protects resources against accidental management-plane deletion while allowing authorized modifications.

## Azure Cost Management and Budget Alerts

### Project Objective

Monitor Azure infrastructure spending, analyze resource costs, and implement budget alerts to improve cloud financial governance.

### Lab Configuration

| Configuration | Value |
|---|---|
| Budget Name | MonthlyBudget |
| Monthly Budget | $200 |
| Evaluated Spend | $8.58 |
| Budget Utilization | 4.29% |
| Monthly Cost Forecast | $111.63 |
| Budget Reset Period | Monthly |
| Alert Type | Actual Cost |

### Budget Alert Configuration

| Threshold | Alert Amount |
|---|---|
| 50% | $100 |
| 80% | $160 |
| 100% | $200 |

### Hands-on Implementation

- Reviewed Azure Cost Management.
- Analyzed accumulated and daily resource costs.
- Reviewed service-level spending.
- Identified virtual machine and storage costs.
- Analyzed monthly spending forecasts.
- Reviewed the existing monthly budget.
- Configured and verified three budget alert thresholds.
- Reviewed email notification settings.
- Protected sensitive billing information.

### Budget Alert Verification

![Azure Budget Alerts](AZ104-Lab18-Budget-Alerts.png)

### Skills Demonstrated

- Azure Cost Management
- Azure Budget Administration
- Cost Analysis and Forecasting
- Budget Alert Configuration
- Cloud Cost Optimization
- Cloud Financial Governance
- Resource Cost Monitoring
- FinOps Fundamentals

### Project Outcome

Successfully reviewed Azure infrastructure costs and configured budget alerts at 50%, 80%, and 100% of the monthly budget.

Demonstrated practical cloud cost monitoring and financial governance in an Azure lab environment.

Budget alerts provide spending notifications but do not automatically stop Azure resources.


## Azure Blob Storage and Data Recovery

### Project Objective

Implemented and tested Azure Blob Storage data protection and recovery capabilities in a hands-on lab environment.

### Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Storage Account | az104restorelab01 |
| Container | az104-lab-data |
| Blob Type | Block Blob |
| Access Tier | Hot |
| Soft Delete Retention | 7 days |
| Test File | az104-test.txt |
| File Size | 97 bytes |

### Hands-on Implementation

- Created an Azure Blob Storage container.
- Uploaded and inspected a test file.
- Reviewed Azure Storage access tiers.
- Verified server-side encryption.
- Verified blob and container soft delete settings.
- Simulated accidental file deletion.
- Located the soft-deleted blob.
- Successfully recovered the deleted file.
- Verified the original file contents after recovery.

### Recovery Results

| Test | Result |
|---|---|
| Blob Upload | Successful |
| Soft Deletion | Successful |
| Deleted Blob Identification | Successful |
| Blob Recovery | Successful |
| File Content Verification | Successful |

### Skills Demonstrated

- Azure Storage Administration
- Azure Blob Storage
- Storage Containers
- Storage Access Tiers
- Azure Data Protection
- Soft Delete Recovery
- Data Integrity Verification
- Disaster Recovery Fundamentals

### Recovery Verification Screenshot

The following screenshot demonstrates that the original file contents were successfully recovered after accidental deletion.

![Azure Blob Recovery Verification](Azure-Blob-Recovery-Verification.png)

### Project Outcome

Successfully demonstrated Azure Blob Storage recovery using the Soft Delete feature, validating practical storage administration and data protection skills aligned with AZ-104.

## Azure Blob Versioning and Recovery

### Project Objective

Implemented Azure Blob versioning to protect data against accidental modifications and restore previous file versions.

### Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Storage Account | az104restorelab01 |
| Container | az104-lab-data |
| Test File | az104-test.txt |
| Blob Versioning | Enabled |
| Access Tier | Hot |

### Hands-on Implementation

- Enabled Azure Blob versioning.
- Modified an existing blob.
- Verified automatic version creation.
- Reviewed blob version history.
- Restored a previous blob version.
- Verified original file contents after restoration.

### Recovery Results

| Test | Result |
|---|---|
| Blob Versioning | Successful |
| Version Creation | Successful |
| Version History Verification | Successful |
| Previous Version Restoration | Successful |
| Data Integrity Verification | Successful |

### Skills Demonstrated

- Azure Storage Administration
- Azure Blob Versioning
- Data Protection
- Version History Management
- Data Recovery
- Data Integrity Verification
- Disaster Recovery Fundamentals

### Blob Version History Screenshot

![Azure Blob Version History](Azure-Blob-Version-History.png)

### Blob Versioning Recovery Screenshot

![Azure Blob Versioning Recovery](Azure-Blob-Versioning-Recovery.png)

### Project Outcome

Successfully implemented and tested Azure Blob versioning, restored a previous file version, and verified data integrity in a hands-on Azure lab environment aligned with AZ-104.

---

## Azure Blob Storage Lifecycle Management

### Project Objective

Implement an automated Azure Storage lifecycle management policy to optimize storage costs and manage blob access tiers.

### Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Storage Account | az104restorelab01 |
| Container | az104-lab-data |
| Policy Name | AZ104-Hot-To-Cool |
| Blob Type | Block Blob |
| Source Tier | Hot |
| Destination Tier | Cool |
| Modification Threshold | 30 days |
| Policy Status | Enabled |

### Hands-on Implementation

- Configured Azure Blob Storage lifecycle management.
- Created an automated Hot-to-Cool tiering policy.
- Configured a 30-day modification threshold.
- Applied container-specific blob filtering.
- Verified the lifecycle policy using JSON Code View.
- Confirmed that no automatic deletion was configured.

### Validation Results

| Test | Result |
|---|---|
| Lifecycle Policy Creation | Successful |
| Policy Activation | Successful |
| Container Filtering | Successful |
| JSON Configuration Verification | Successful |
| Automatic Deletion Prevention | Verified |
| Actual Tier Transition | Not yet tested |

### Skills Demonstrated

- Azure Storage Administration
- Azure Blob Lifecycle Management
- Automated Storage Tiering
- Azure Cost Optimization
- JSON Policy Configuration
- Storage Policy Management
- Data Governance Fundamentals

### Lifecycle Policy Verification Screenshot

![Azure Blob Lifecycle Policy](Azure-Blob-Lifecycle-Policy.png)

### Project Outcome

Successfully configured and verified an automated Azure Blob Storage lifecycle management policy designed to optimize storage costs by transitioning eligible block blobs to the Cool access tier more than 30 days after modification. This hands-on project demonstrates practical Azure Storage administration skills aligned with AZ-104.


---

## Azure Key Vault – Security and Secret Lifecycle Management

### Project Objective

Implement secure management of secrets and encryption keys using Azure Key Vault, Azure RBAC, managed identities, and data protection mechanisms.

### Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Service | Azure Key Vault |
| Pricing Tier | Standard |
| Region | East US 2 |
| Authorization | Azure RBAC |
| Soft Delete | Enabled |
| Retention Period | 90 Days |
| Purge Protection | Enabled |

### Hands-on Implementation

- Created and managed an Azure Key Vault encryption key.
- Configured role-based access control (RBAC).
- Assigned the Key Vault Secrets Officer role.
- Verified managed identity encryption permissions.
- Created and managed test secrets.
- Implemented secret versioning and simulated secret rotation.
- Disabled an older secret version.
- Downloaded an encrypted secret backup.
- Performed secret deletion and recovery.
- Verified soft-delete and purge protection settings.
- Removed temporary Secrets Officer permissions after testing.

### Validation Results

| Test | Result |
|---|---|
| Encryption Key Creation | Successful |
| RBAC Role Assignment | Successful |
| Managed Identity Permissions | Verified |
| Secret Creation | Successful |
| Secret Versioning | Successful |
| Secret Rotation Simulation | Successful |
| Older Version Deactivation | Successful |
| Secret Backup Download | Successful |
| Soft Delete | Verified |
| Secret Recovery | Successful |
| Purge Protection | Enabled |
| Temporary Role Removal | Verified |

### Skills Demonstrated

- Azure Key Vault Administration
- Azure Identity and Access Management
- Role-Based Access Control (RBAC)
- Managed Identities
- Encryption Key Management
- Secrets Management
- Secret Rotation and Versioning
- Backup and Recovery
- Cloud Security
- Least Privilege Access
- Data Protection and Governance

### Implementation Screenshots

#### Encryption Key Creation

![Encryption Key Creation](Azure-KeyVault-Encryption-Key-Created.png)

#### Managed Identity and RBAC

![Managed Identity RBAC](Azure-KeyVault-Managed-Identity-RBAC.png)

#### Soft Delete and Purge Protection

![Purge Protection](Azure-KeyVault-Purge-Protection.png)

#### Secret Creation

![Secret Creation](Azure-Key-Vault-Secret-Created.png)

#### Secret Versioning

![Secret Versioning](Azure-Key-Vault-Secret-Versioning.png)

#### Secret Recovery and Version Status

![Secret Recovery](Azure-KeyVault-Secret-Recovery.png)

### Project Outcome

Successfully implemented and validated Azure Key Vault security controls, encryption key management, secret lifecycle management, role-based permissions, and recovery mechanisms in a hands-on Azure administration lab.

This project demonstrates practical cloud security, identity management, and data protection skills relevant to Azure Administrator and Cloud Engineer roles.

### Security Considerations

- Used test credentials for lab activities.
- Excluded secret values and encrypted backup files from the public repository.
- Applied resource-level permissions.
- Removed temporary access permissions after testing.
- Enabled protection against premature permanent deletion.

---
---

## Azure Managed Identity and Key Vault Integration

### Project Objective

Implement passwordless authentication between an Azure
virtual machine and Azure Key Vault using a system-assigned
managed identity and role-based access control (RBAC).

### Hands-on Implementation

- Enabled system-assigned managed identity on an Azure VM.
- Assigned the Key Vault Secrets User role at resource scope.
- Configured Microsoft Entra ID authentication.
- Requested an access token using Azure Instance Metadata
  Service (IMDS).
- Configured REST API authorization using PowerShell.
- Successfully retrieved a Key Vault secret.
- Verified secret retrieval without exposing its value.
- Removed sensitive variables from the PowerShell session.

### Validation Results

| Test | Result |
|---|---|
| Managed Identity Configuration | Successful |
| RBAC Role Assignment | Successful |
| Access Token Generation | Successful |
| Bearer Token Authentication | Verified |
| Key Vault Secret Retrieval | Successful |
| Secret Retrieval Verification | True |
| PowerShell Variable Cleanup | Completed |

### Skills Demonstrated

- Azure Managed Identity
- Microsoft Entra ID
- Azure Key Vault Administration
- Role-Based Access Control (RBAC)
- Passwordless Authentication
- Azure REST API Integration
- Windows PowerShell
- Cloud Identity and Access Management
- Secure Credential Management
- Principle of Least Privilege

### Verification Screenshot

![Managed Identity Secret Retrieval](Azure-Managed-Identity-Secret-Retrieval.png)

### Security Considerations

- Used test credentials for lab activities.
- Restricted permissions to the Key Vault resource.
- Avoided storing authentication credentials in scripts.
- Excluded access tokens and secret values from GitHub.
- Removed sensitive PowerShell variables after testing.

### Project Outcome

Successfully implemented and validated passwordless
authentication between an Azure virtual machine and
Azure Key Vault, demonstrating practical cloud security,
identity management, and secure application integration
skills relevant to Azure Administrator and Cloud Engineer
roles.

---

## Azure Infrastructure as Code (IaC) — ARM Template Deployment

### Project Objective

Implement Infrastructure as Code using Azure Resource
Manager (ARM) templates to automate the deployment of
Azure networking resources through declarative JSON
configuration.

### Lab Environment

| Component | Configuration |
|---|---|
| Cloud Platform | Microsoft Azure |
| Deployment Method | ARM Template |
| Template Language | JSON |
| Resource Type | Network Security Group |
| Resource Name | AZ104-IAC-NSG |
| Resource Group | Practice-skills |
| Region | East US 2 |
| Deployment Status | Successful |

### Hands-on Implementation

- Created a custom Azure Resource Manager template.
- Defined a Network Security Group using JSON.
- Configured the resource API version.
- Used a resource group location expression.
- Deployed the template through the Azure Portal.
- Verified successful resource provisioning.
- Validated default inbound and outbound security rules.
- Published the ARM template source code to GitHub.
- Documented deployment and verification evidence.

### ARM Template Source Code

[View ARM Template JSON](arm-templates/nsg-deployment.json)

### Validation Results

| Test | Result |
|---|---|
| ARM Template Creation | Successful |
| Template Deployment | Successful |
| NSG Resource Provisioning | Successful |
| Default Inbound Rules | Verified |
| Default Outbound Rules | Verified |
| GitHub Source Code Publication | Successful |
| Custom Security Rules | None configured |
| Subnet and NIC Association | None configured |

### Skills Demonstrated

- Infrastructure as Code (IaC)
- Azure Resource Manager (ARM)
- JSON Template Development
- Azure Infrastructure Automation
- Declarative Resource Configuration
- Azure Network Security Groups
- Automated Resource Provisioning
- Azure Deployment Validation
- GitHub Source Code Management
- Cloud Infrastructure Documentation

### Deployment Verification Screenshots

#### Successful ARM Template Deployment

![ARM Template Deployment](Azure-ARM-Template-Deployment-Success.png)

#### Network Security Group Verification

![NSG Verification](Azure-ARM-Template-NSG-Verification.png)

### Security Considerations

- Excluded credentials and sensitive identifiers
  from the ARM template.
- Sanitized deployment verification screenshots.
- Retained default NSG security rules.
- Avoided creating unnecessary inbound access rules.
- Kept the lab NSG isolated from existing workloads.

### Project Outcome

Successfully deployed an Azure Network Security Group
using an ARM template, demonstrating practical
Infrastructure as Code, declarative configuration,
automated resource provisioning, and deployment
validation skills relevant to Azure Administrator,
Cloud Engineer, and DevOps Engineer roles.

The NSG was deployed as a standalone lab resource.
Live network traffic filtering was not tested in
this exercise.

---

## Azure Bicep – Infrastructure as Code (IaC)

### Project Objective

Deploy an Azure Network Security Group using Azure Bicep
and Azure CLI to demonstrate automated infrastructure
provisioning and deployment validation.

### Lab Environment

- Platform: Microsoft Azure
- Resource Group: Practice-skills
- Region: East US 2
- Deployment Tool: Azure CLI
- Infrastructure as Code: Azure Bicep
- Resource: AZ104-BICEP-NSG

### Implementation Steps

- Installed and verified the Azure Bicep CLI.
- Created a declarative Bicep template.
- Configured a resource location parameter.
- Validated the Bicep template.
- Performed What-If deployment analysis.
- Deployed the Network Security Group using Azure CLI.
- Verified successful resource provisioning.
- Published source code and evidence to GitHub.

### Source Code

[Bicep Deployment Template](bicep-templates/main.bicep)

### Validation Results

| Test | Result |
|---|---|
| Bicep CLI Installation | Successful |
| Template Validation | Successful |
| What-If Analysis | Successful |
| Resources to Create | 1 |
| Existing Resources Ignored | 16 |
| Bicep Deployment | Succeeded |
| NSG Verification | Succeeded |

### Skills Demonstrated

- Azure Bicep
- Infrastructure as Code (IaC)
- Azure CLI
- Azure Cloud Shell
- Declarative Infrastructure Configuration
- Automated Resource Provisioning
- Deployment Validation
- What-If Analysis
- Azure Network Security Groups
- GitHub Version Control

### Verification Screenshots

#### What-If Deployment Analysis

![Bicep What-If](Azure-Bicep-What-If-Validation.png)

#### Successful Bicep Deployment

![Bicep Deployment](Azure-Bicep-Deployment-Success.png)

#### Network Security Group Verification

![Bicep NSG](Azure-Bicep-NSG-Verification.png)

### Security Considerations

- Excluded credentials and sensitive identifiers.
- Sanitized deployment screenshots.
- Retained default NSG security rules.
- Avoided unnecessary inbound access rules.
- Deployed a standalone lab resource.

### Project Outcome

Successfully deployed and verified an Azure Network
Security Group using Azure Bicep and Azure CLI,
demonstrating practical infrastructure automation
skills relevant to Azure Administrator, Cloud Engineer,
and DevOps Engineer roles.

Live network traffic filtering was not tested in this lab.


### Advanced Bicep Deployment and Troubleshooting

#### Objectives

- Troubleshoot Bicep CLI installation issues.
- Compile Bicep templates into ARM JSON.
- Resolve Azure resource group deployment errors.
- Preview infrastructure changes before deployment.
- Verify successful provisioning and network isolation.

#### Troubleshooting and Resolution

| Issue | Resolution |
|---|---|
| Bicep CLI not found | Installed Bicep using Azure CLI |
| ResourceGroupNotFound | Identified the correct resource group using Azure CLI |

#### Deployment Results

| Property | Result |
|---|---|
| Resource Group | Practice-skills |
| Region | East US 2 |
| Resource Name | NSG-BICEP-LAB |
| ARM Compilation | Successful |
| Deployment Validation | Successful |
| What-If Analysis | 1 to create, 17 to ignore |
| Provisioning Status | Succeeded |
| Custom Security Rules | 0 |
| Default Security Rules | 6 |
| Associated Subnets | None |
| Associated Network Interfaces | None |

#### Deployment Evidence

- [Bicep CLI Installation](Azure-Bicep-CLI-Installation-Verified.png)
- [Bicep Template](Azure-Bicep-NSG-Template.png)
- [ARM Compilation](Azure-Bicep-ARM-Compilation-Success.png)
- [Deployment Validation](Azure-Bicep-Deployment-Validation-Success.png)
- [What-If Analysis](Azure-Bicep-WhatIf-Analysis-Success.png)
- [Successful Deployment](Azure-Bicep-NSG-Deployment-Success.png)
- [Resource Verification](Azure-Bicep-NSG-Resource-Verification.png)
- [Network Isolation](Azure-Bicep-NSG-Isolation-Verification.png)

#### Skills Demonstrated

- Infrastructure as Code (IaC)
- Azure Bicep and ARM templates
- Azure CLI administration
- Deployment troubleshooting
- Infrastructure change management
- Network security automation

#### Lab Limitations

The NSG was deployed without association to a subnet or
network interface. Live network traffic filtering was
not tested.

The existing repository Bicep template uses a different
NSG name but follows the same resource configuration.


## Microsoft Certifications

- Microsoft Certified: Azure Administrator Associate (AZ-104)
- Microsoft Certified: Azure Fundamentals (AZ-900)

[Verify my Microsoft Certification](https://learn.microsoft.com/en-us/users/jeanjaqueskongolo-3768/credentials/certification/azure-administrator)

## About This Portfolio

This portfolio demonstrates hands-on Microsoft Azure
administration, infrastructure deployment, networking,
security, PowerShell troubleshooting, backup, recovery
and cost optimization through practical lab projects.

## Azure Cost Management and Optimization

### Project Objective
Analyze Azure resource spending and implement cost
optimization and budget monitoring strategies.

### Hands-On Tasks Completed

- Analyzed resource spending using Azure Cost Management.
- Identified virtual machine and managed disk costs.
- Converted Premium SSD (P10) to Standard SSD (E10).
- Verified the updated managed disk configuration.
- Deallocated the Azure virtual machine.
- Created a $50 monthly budget.

### Budget Alert Configuration

| Alert Type | Threshold |
|------------|-----------|
| Actual cost | 50% |
| Actual cost | 80% |
| Actual cost | 100% |
| Forecasted cost | 100% |

### Results

- Successfully implemented cost optimization measures.
- Configured proactive budget monitoring and alerts.
- Actual cost savings have not yet been measured.

### Skills Demonstrated

- Azure Cost Management
- Cloud cost optimization
- Managed disk administration
- Virtual machine lifecycle management
- Budget configuration and forecasting
- Cloud financial governance

### Lab Status
Completed.

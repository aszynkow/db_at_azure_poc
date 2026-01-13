# Infra + VM Cluster - Azure Oracle Database Complete Deployment

[![Terraform](https://img.shields.io/badge/Terraform-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](../../LICENSE)

Comprehensive Terraform module for deploying complete Oracle Database infrastructure on Microsoft Azure. This module provisions both Exadata infrastructure and VM Clusters in a single, integrated deployment.

## 📋 Overview

This module is the complete solution for Oracle Database infrastructure on Azure:

- **Exadata Infrastructure** (compute and storage nodes)
- **Oracle Cloud VM Cluster** (database compute layer)
- **Network Integration** (subnets, security groups, DNS)
- **Storage Configuration** (block storage, backup storage)
- **Security & Access** (SSH keys, IAM policies, encryption)
- **Monitoring & Observability** (Azure Monitor integration)

## 🎯 Use Cases

**Use this module when you:**
- Deploying Oracle Database on Azure from scratch
- Need complete control over infrastructure and cluster
- Want to deploy in a single coordinated operation
- Require full infrastructure customization
- Building production database environments

## 🔧 Prerequisites

### Required
- **Terraform** ≥ 1.0
- **Azure CLI** installed and configured (`az --version`)
- **Azure Subscription** with billing enabled
- **Appropriate IAM Roles**:
  - Contributor or Owner role on subscription/resource group
  - Permission to create: compute, networking, storage, key vaults
- **SSH Key Pair** for node access (or generate new)

### Resource Quotas
- **CPU Cores**: Sufficient quota for Exadata deployment (typically 32+ cores)
- **Storage Accounts**: Quota for backup and database storage
- **Network Interfaces**: Sufficient quota for cluster nodes
- **Public IPs**: If using internet-facing endpoints

### Optional
- **Terraform Cloud/Enterprise** for remote state
- **Azure DevOps** for CI/CD pipelines
- **GitHub** for version control
- **Vault** for secrets management

## 📦 Module Inputs

### Subscription & Resource Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `subscription_id` | string | Yes | Azure Subscription ID | `12345678-1234-1234-1234-123456789012` |
| `resource_group_name` | string | Yes | Azure Resource Group name | `rg-oracle-eastus` |
| `location` | string | Yes | Azure region | `eastus`, `eastus2`, `westus2` |
| `environment` | string | Yes | Environment name | `prod`, `nonprod`, `dev` |

### Exadata Infrastructure Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `exadata_infrastructure_name` | string | Yes | Infrastructure name | `prod-exadata-1` |
| `exadata_shape` | string | Yes | Infrastructure shape | `Exadata.X9M`, `Exadata.X8M` |
| `compute_node_count` | number | Yes | Number of compute nodes | `2`, `3` |
| `storage_node_count` | number | Yes | Number of storage nodes | `3`, `4` |
| `enabled_scans` | list(string) | Yes | SCAN network interfaces | `["scan0", "scan1", "scan2"]` |

### VM Cluster Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `vm_cluster_name` | string | Yes | VM Cluster identifier | `prod-vm-cluster-1` |
| `cpu_core_count` | number | Yes | CPU cores for cluster | `16`, `32`, `52` |
| `memory_size_gb` | number | Yes | Memory in GB | `256`, `512` |
| `gi_version` | string | Yes | Grid Infrastructure version | `21.0.0.0`, `19.0.0.0` |
| `hostname_prefix` | string | Yes | Node hostname prefix | `prod-db` |
| `license_type` | string | No | License model | `LICENSE_INCLUDED`, `BRING_YOUR_OWN_LICENSE` |

### Network Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `virtual_network_name` | string | Yes | VNet name | `vnet-oracle` |
| `virtual_network_cidr` | string | Yes | VNet address space | `10.0.0.0/16` |
| `management_subnet_cidr` | string | Yes | Management subnet | `10.0.1.0/24` |
| `database_subnet_cidr` | string | Yes | Database subnet | `10.0.2.0/24` |
| `backup_subnet_cidr` | string | No | Backup subnet | `10.0.3.0/24` |
| `dns_servers` | list(string) | No | Custom DNS servers | `["8.8.8.8", "8.8.4.4"]` |

### Storage Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `storage_account_tier` | string | No | Storage tier | `Standard`, `Premium` |
| `storage_account_replication` | string | No | Replication type | `LRS`, `GRS`, `RAGRS` |
| `backup_storage_gb` | number | No | Backup storage size | `1024`, `2048` |
| `enable_backup_vault` | bool | No | Create backup vault | `true` |

### Security Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `ssh_public_key` | string | Yes | SSH public key for nodes | SSH key content |
| `key_vault_name` | string | No | Azure Key Vault name | `kv-oracle-prod` |
| `enable_encryption` | bool | No | Enable disk encryption | `true` |
| `nsg_inbound_rules` | list(object) | No | Network security rules | See below |

### Tags and Metadata

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `tags` | map(string) | No | Azure resource tags | `{"Environment": "prod", "Owner": "dba"}` |
| `enable_monitoring` | bool | No | Azure Monitor integration | `true` |
| `enable_diagnostic_logs` | bool | No | Enable diagnostic logging | `true` |

## 📤 Module Outputs

```hcl
output "exadata_infrastructure_id" {
  description = "Exadata Infrastructure resource ID"
  value       = azurerm_oracle_exadata_infrastructure.primary.id
}

output "exadata_fqdn" {
  description = "Exadata Infrastructure FQDN"
  value       = azurerm_oracle_exadata_infrastructure.primary.fqdn
}

output "vm_cluster_id" {
  description = "VM Cluster resource ID"
  value       = azurerm_oracle_vmcluster.primary.id
}

output "vm_cluster_fqdn" {
  description = "VM Cluster FQDN"
  value       = azurerm_oracle_vmcluster.primary.fqdn
}

output "scan_ips" {
  description = "SCAN IP addresses"
  value       = azurerm_oracle_vmcluster.primary.scan_ips
}

output "vip_ips" {
  description = "Virtual IP addresses"
  value       = azurerm_oracle_vmcluster.primary.vip_ips
}

output "virtual_network_id" {
  description = "Virtual Network resource ID"
  value       = azurerm_virtual_network.primary.id
}

output "database_subnet_id" {
  description = "Database Subnet resource ID"
  value       = azurerm_subnet.database.id
}

output "backup_vault_id" {
  description = "Backup Vault resource ID"
  value       = try(azurerm_recovery_services_vault.backup[0].id, null)
}

output "key_vault_id" {
  description = "Key Vault resource ID"
  value       = try(azurerm_key_vault.primary[0].id, null)
}

output "allocated_cpu_cores" {
  description = "VM Cluster allocated CPU cores"
  value       = azurerm_oracle_vmcluster.primary.cpu_core_count
}

output "allocated_memory_gb" {
  description = "VM Cluster allocated memory in GB"
  value       = azurerm_oracle_vmcluster.primary.memory_size_gb
}
```

## 🚀 Getting Started

### 1. Prepare Your Environment

```bash
# Generate SSH key pair (if not existing)
ssh-keygen -t rsa -b 4096 -f ~/.ssh/oracle_azure -N ""

# Set Azure subscription
az account set --subscription "<subscription-id>"

# Verify resource group
az group create --name "rg-oracle-eastus" --location "eastus"

# Check quota for resources
az vm list-usage --location "eastus" --query "[?name.value=='cores']"
```

### 2. Initialize Terraform

```bash
# Navigate to module directory
cd db_at_azure_poc/azure/infra+vmcluster

# Initialize Terraform
terraform init

# Validate configuration
terraform validate
```

### 3. Create Variables File

```bash
# Copy example variables
cp terraform.tfvars.example terraform.tfvars

# Edit with your values
editor terraform.tfvars
```

### Example `terraform.tfvars`

```hcl
subscription_id          = "12345678-1234-1234-1234-123456789012"
resource_group_name      = "rg-oracle-eastus"
location                 = "eastus"
environment              = "prod"

# Exadata Infrastructure
exadata_infrastructure_name = "prod-exadata-1"
exadata_shape               = "Exadata.X9M"
compute_node_count          = 2
storage_node_count          = 3
enabled_scans               = ["scan0", "scan1", "scan2"]

# VM Cluster
vm_cluster_name = "prod-vm-cluster-1"
cpu_core_count  = 32
memory_size_gb  = 512
gi_version      = "21.0.0.0"
hostname_prefix = "prod-db"
license_type    = "LICENSE_INCLUDED"

# Network
virtual_network_name     = "vnet-oracle"
virtual_network_cidr     = "10.0.0.0/16"
management_subnet_cidr   = "10.0.1.0/24"
database_subnet_cidr     = "10.0.2.0/24"
backup_subnet_cidr       = "10.0.3.0/24"

# Security
ssh_public_key       = file("~/.ssh/oracle_azure.pub")
key_vault_name       = "kv-oracle-prod-12345"
enable_encryption    = true

# Storage & Monitoring
storage_account_tier     = "Premium"
storage_account_replication = "GRS"
backup_storage_gb        = 1024
enable_monitoring        = true
enable_diagnostic_logs   = true

tags = {
  Environment = "production"
  Owner       = "database-team"
  CostCenter  = "IT-0001"
  Project     = "Oracle-Migration"
}
```

### 4. Plan Deployment

```bash
# Review planned changes
terraform plan -out=tfplan

# Detailed plan review
terraform plan -out=tfplan -detailed-exit-code

# Save plan for later review
terraform plan -json | jq '.' > tfplan.json
```

### 5. Apply Configuration

```bash
# Apply with saved plan
terraform apply tfplan

# Or apply with auto-approval (use with caution)
terraform apply -auto-approve

# Display all outputs
terraform output

# Display specific output
terraform output vm_cluster_fqdn
```

### 6. Verify Deployment

```bash
# Check infrastructure status
az oracle exadata-infrastructure show \
  --exadata-infrastructure-name "prod-exadata-1" \
  --resource-group "rg-oracle-eastus" \
  --location "eastus"

# Check VM Cluster status
az oracle vmcluster show \
  --vm-cluster-name "prod-vm-cluster-1" \
  --resource-group "rg-oracle-eastus" \
  --location "eastus"

# Verify networking
az network vnet show --name "vnet-oracle" --resource-group "rg-oracle-eastus"
```

## 🔑 Key Features

### Exadata Infrastructure
- **Compute Nodes**: 2-4 nodes with 52 OCPUs each
- **Storage Nodes**: 3-6 nodes with 14TB each
- **Network**: Redundant InfiniBand fabric
- **I/O**: Up to 1.5TB/s per storage node

### VM Cluster
- **CPU Allocation**: 8 to 52 OCPUs per cluster
- **Memory**: 64GB to 768GB per cluster
- **Multiple Databases**: Multiple CDB/PDB deployments
- **High Availability**: Cluster Ready Services (CRS)

### Network
- **Virtual Network**: Full isolation and segmentation
- **Multiple Subnets**: Management, database, backup layers
- **Security Groups**: Micro-segmentation rules
- **DNS Integration**: Azure DNS or custom DNS servers

### Storage
- **Block Storage**: Premium SSD or Standard options
- **Backup Storage**: Separate backup infrastructure
- **Data Redundancy**: LRS, GRS, or RAGRS replication
- **Encryption**: At-rest and in-transit encryption

### Security
- **SSH Authentication**: Key-based node access
- **Azure Key Vault**: Secrets and encryption keys
- **Encryption**: Disk encryption and TDE support
- **Network Security Groups**: Layer 4 firewalling
- **Azure Policy**: Compliance enforcement

### Operations
- **Monitoring**: Azure Monitor metrics and alerts
- **Diagnostics**: Structured logging to Log Analytics
- **Backups**: Azure Backup integration
- **Patch Management**: Coordinated maintenance windows

## 📋 Deployment Sequence

### Phase 1: Network Foundation (5-10 minutes)
1. Create Azure Resource Group
2. Deploy Virtual Network
3. Create subnets (management, database, backup)
4. Configure Network Security Groups
5. Setup DNS resolution

### Phase 2: Storage (5-10 minutes)
1. Create Storage Accounts
2. Configure backup storage
3. Setup Key Vault
4. Create storage containers

### Phase 3: Exadata Infrastructure (60-90 minutes)
1. Validate node capacity
2. Create Exadata Infrastructure resource
3. Configure InfiniBand fabric
4. Apply storage policies
5. Verify infrastructure health

### Phase 4: VM Cluster (60-90 minutes)
1. Wait for Exadata infrastructure ready
2. Create VM Cluster resource
3. Configure Grid Infrastructure
4. Setup SCAN and VIP networks
5. Configure cluster services

## ⚠️ Important Considerations

### Deployment Duration
- **Total Time**: 2-3 hours typical
- **Exadata Setup**: 60-90 minutes
- **VM Cluster Setup**: 60-90 minutes
- **Parallelization**: Limited due to infrastructure dependencies

### Cost Implications
- **Exadata Infrastructure**: $0.60-$1.00 per OCPU/hour
- **VM Cluster**: $0.30-$0.50 per OCPU/hour
- **Storage**: $0.10-$0.50 per GB/month
- **Backup**: $0.05-$0.20 per GB/month
- **Data Transfer**: $0.02 per GB (egress)

### Capacity Planning
- **CPU**: Plan for 60-70% utilization maximum
- **Memory**: Reserve 20% for system overhead
- **Storage**: Plan for 2-3x growth over 3 years
- **Network**: Plan for traffic spikes

### Connectivity
- **On-Premises**: Setup ExpressRoute or VPN
- **Other Azure Services**: Use Azure backbone network
- **Internet**: Optional public IP/NAT gateway

## 🔄 Day-2 Operations

### Scaling Resources

```bash
# Scale VM Cluster CPU cores
terraform apply -var="cpu_core_count=48"

# Scale memory allocation
terraform apply -var="memory_size_gb=768"
```

### Updating Configuration

```bash
# Update Grid Infrastructure version
terraform apply -var="gi_version=21.0.0.0"

# Modify network rules
terraform apply -var="nsg_inbound_rules=[...]"
```

### Backup & Recovery

```bash
# Enable backup vault
terraform apply -var="enable_backup_vault=true"

# Configure backup policies
terraform apply -var="backup_storage_gb=2048"
```

## 🐛 Troubleshooting

### Common Issues

**Issue**: Deployment fails with quota exceeded
```bash
# Check current quota usage
az vm list-usage --location "eastus" --query "[?name.value=='cores']"

# Request quota increase via Azure Portal
# Or use Azure support
```

**Issue**: Exadata infrastructure provisioning timeout
```bash
# Check infrastructure status
az oracle exadata-infrastructure show --name "prod-exadata-1" \
  --resource-group "rg-oracle-eastus" --location "eastus"

# Check for errors in activity log
az monitor activity-log list --resource-group "rg-oracle-eastus" \
  --max-items 50
```

**Issue**: VM Cluster creation fails
```bash
# Verify Exadata infrastructure is ready
az oracle exadata-infrastructure show --name "prod-exadata-1" \
  --query "lifecycleState"

# Check cluster-specific errors
terraform show
```

## 📚 Related Documentation

- [Azure Terraform Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Oracle Azure Integration](https://learn.microsoft.com/en-us/azure/oracle/)
- [Exadata Cloud at Customer](https://docs.oracle.com/en/cloud/paas/exadata-cloud-at-customer/)
- [Azure Networking Concepts](https://learn.microsoft.com/en-us/azure/virtual-network/)
- [Azure Security Best Practices](https://learn.microsoft.com/en-us/azure/security/)

## 📞 Support & Troubleshooting

For assistance:
1. Review Azure activity logs for deployment errors
2. Check Terraform state file: `terraform show`
3. Verify Azure CLI connectivity: `az account show`
4. Contact Azure Oracle support team
5. Review Microsoft learn modules for Azure Oracle services

## 📝 License

This module is licensed under the MIT License. See [LICENSE](../../LICENSE) file for details.

---

**Last Updated**: January 2026
**Terraform Version**: ≥ 1.0
**Provider Versions**: azurerm ≥ 3.0, oracle ≥ 1.0
**Azure Region Support**: All public Azure regions

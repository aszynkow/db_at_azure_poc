# VM Cluster - Azure Oracle Database Deployment

[![Terraform](https://img.shields.io/badge/Terraform-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](../../LICENSE)

Terraform module for deploying Oracle Cloud VM Clusters on Microsoft Azure. This module focuses on VM cluster provisioning and assumes Exadata infrastructure already exists.

## 📋 Overview

This module provisions and configures Oracle Cloud VM Clusters on Azure infrastructure:

- **Oracle Cloud VM Cluster deployment**
- **Grid Infrastructure (GI) configuration**
- **CPU core and memory allocation**
- **Hostname and networking setup**
- **License management and monitoring**
- **Integration with existing Exadata infrastructure**

## 🎯 Use Cases

**Use this module when you:**
- Have existing Exadata infrastructure on Azure
- Need to deploy additional VM clusters
- Want to manage clusters separately from infrastructure
- Require flexible compute resource allocation
- Need to scale database workloads independently

## 🔧 Prerequisites

### Required
- **Terraform** ≥ 1.0
- **Azure CLI** installed and configured
- **Azure Subscription** with appropriate permissions
- **Existing Exadata Infrastructure** on Azure
- **Existing Database Subnet** and networking configured

### Recommended
- **Terraform Cloud/Enterprise** for state management
- **Azure DevOps** for CI/CD integration
- **Azure Policy** for governance and compliance

## 📦 Module Inputs

### Core Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `subscription_id` | string | Yes | Azure Subscription ID | `12345678-1234-1234-1234-123456789012` |
| `resource_group_name` | string | Yes | Azure Resource Group name | `rg-oracle-eastus` |
| `location` | string | Yes | Azure region | `eastus` |
| `environment` | string | Yes | Environment name | `prod`, `nonprod`, `dev` |

### VM Cluster Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `vm_cluster_name` | string | Yes | VM Cluster identifier | `prod-vm-cluster-1` |
| `exadata_infrastructure_id` | string | Yes | Exadata infrastructure resource ID | `/subscriptions/.../infra-1` |
| `cpu_core_count` | number | Yes | Number of CPU cores | `8`, `16`, `32` |
| `memory_size_gb` | number | Yes | Memory allocation in GB | `128`, `256`, `512` |
| `gi_version` | string | Yes | Grid Infrastructure version | `19.0.0.0`, `21.0.0.0` |
| `hostname_prefix` | string | Yes | Hostname prefix for cluster nodes | `prod-db` |
| `license_type` | string | No | License model | `LICENSE_INCLUDED`, `BRING_YOUR_OWN_LICENSE` |
| `ocpus` | number | No | Oracle CPUs (overrides cpu_core_count) | `8`, `16` |

### Network Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `subnet_id` | string | Yes | Subnet resource ID for cluster | `/subscriptions/.../subnets/db-subnet` |
| `private_ip_address` | string | No | Private IP for cluster | `10.0.1.100` |
| `dns_name_label` | string | No | DNS name for cluster | `prod-db-cluster` |

### Database Configuration

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `time_zone` | string | No | Database time zone | `UTC`, `America/New_York` |
| `ntp_servers` | list(string) | No | NTP server addresses | `["ntp1.company.com", "ntp2.company.com"]` |
| `scan_ips` | list(string) | No | SCAN IP addresses | `["10.0.1.50", "10.0.1.51", "10.0.1.52"]` |

### Tags and Metadata

| Variable | Type | Required | Description | Example |
|----------|------|----------|-------------|---------|
| `tags` | map(string) | No | Azure resource tags | `{"Environment": "prod", "Owner": "dba-team"}` |
| `backup_enabled` | bool | No | Enable automated backups | `true` |
| `monitoring_enabled` | bool | No | Enable Azure Monitor integration | `true` |

## 📤 Module Outputs

```hcl
output "vm_cluster_id" {
  description = "VM Cluster resource ID"
  value       = azurerm_oracle_vmcluster.primary.id
}

output "vm_cluster_fqdn" {
  description = "Fully qualified domain name of the VM Cluster"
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

output "hostname_prefix" {
  description = "Hostname prefix for cluster nodes"
  value       = azurerm_oracle_vmcluster.primary.hostname_prefix
}

output "allocated_cpu_cores" {
  description = "Number of allocated CPU cores"
  value       = azurerm_oracle_vmcluster.primary.cpu_core_count
}

output "allocated_memory_gb" {
  description = "Allocated memory in GB"
  value       = azurerm_oracle_vmcluster.primary.memory_size_gb
}

output "grid_infrastructure_version" {
  description = "Grid Infrastructure version"
  value       = azurerm_oracle_vmcluster.primary.gi_version
}
```

## 🚀 Getting Started

### 1. Prepare Your Environment

```bash
# Set Azure subscription
az account set --subscription "<subscription-id>"

# Verify Exadata infrastructure exists
az oracle vmcluster exadata-infrastructure list \
  --resource-group "<resource-group-name>" \
  --location "<location>"
```

### 2. Initialize Terraform

```bash
# Navigate to module directory
cd db_at_azure_poc/azure/vmcluster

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
subscription_id            = "12345678-1234-1234-1234-123456789012"
resource_group_name        = "rg-oracle-eastus"
location                   = "eastus"
environment                = "prod"

vm_cluster_name            = "prod-vm-cluster-1"
exadata_infrastructure_id  = "/subscriptions/.../infra-1"
cpu_core_count             = 16
memory_size_gb             = 256
gi_version                 = "21.0.0.0"
hostname_prefix            = "prod-db"
license_type               = "LICENSE_INCLUDED"
subnet_id                  = "/subscriptions/.../subnets/db-subnet"

scan_ips                   = ["10.0.1.50", "10.0.1.51", "10.0.1.52"]
time_zone                  = "UTC"
monitoring_enabled         = true
backup_enabled             = true

tags = {
  Environment = "production"
  Owner       = "database-team"
  CostCenter  = "IT-0001"
}
```

### 4. Plan and Apply

```bash
# Review planned changes
terraform plan -out=tfplan

# Apply configuration
terraform apply tfplan

# Display outputs
terraform output
```

## 🔑 Key Features

### Resource Allocation
- **CPU Cores**: Flexible allocation (8 to 52 cores for production, 4 to 16 for non-production)
- **Memory**: Configurable from 64GB to 768GB
- **Storage**: Inherits from Exadata infrastructure

### High Availability
- **Grid Infrastructure**: Clustered configuration with multiple nodes
- **SCAN (Single Client Access Name)**: Load balancing across cluster
- **Virtual IPs (VIPs)**: Transparent failover for databases
- **Data Guard Ready**: Supports physical standby databases

### Security Features
- **Network Security Groups**: Integrated subnet security
- **Private IPs**: Cluster operates on private network
- **SSH Key Authentication**: Secure node access
- **Azure Disk Encryption**: Optional volume encryption
- **Monitoring & Logging**: Azure Monitor integration

### Operational Management
- **Automated Backups**: Azure Backup integration available
- **Performance Monitoring**: Real-time metrics and alerts
- **Patch Management**: Coordinated infrastructure updates
- **License Tracking**: Built-in license type management

## 📋 Configuration Examples

### Example 1: Production VM Cluster (High Performance)

```hcl
vm_cluster_name    = "prod-vm-cluster-1"
cpu_core_count     = 32
memory_size_gb     = 512
gi_version         = "21.0.0.0"
license_type       = "LICENSE_INCLUDED"
backup_enabled     = true
monitoring_enabled = true
environment        = "prod"
```

### Example 2: Development VM Cluster (Cost Optimized)

```hcl
vm_cluster_name    = "dev-vm-cluster-1"
cpu_core_count     = 8
memory_size_gb     = 128
gi_version         = "19.0.0.0"
license_type       = "BRING_YOUR_OWN_LICENSE"
backup_enabled     = false
monitoring_enabled = true
environment        = "dev"
```

## 🔄 Managing Existing Clusters

### Scale CPU Cores

```bash
# Modify variables
terraform apply -var="cpu_core_count=32"

# Or update terraform.tfvars and apply
editor terraform.tfvars
terraform plan
terraform apply
```

### Update Grid Infrastructure

```bash
# Modify GI version
terraform apply -var="gi_version=21.0.0.0"
```

## ⚠️ Important Considerations

### Cluster Lifecycle
- **Creation Time**: 30-60 minutes typically
- **Scaling Operations**: Plan for 10-20 minute outage windows
- **Deletion**: Verify no databases depend on cluster before removal

### Capacity Planning
- **CPU**: Ensure Exadata has sufficient capacity
- **Memory**: Each cluster requires dedicated allocation
- **Network**: Plan SCAN and VIP IP allocations
- **Storage**: Monitor Exadata storage usage

### Upgrades
- **GI Version**: Plan maintenance windows (requires downtime)
- **Patches**: Coordinated with Exadata infrastructure patches
- **Testing**: Always test in non-production first

## 🐛 Troubleshooting

### Common Issues

**Issue**: VM Cluster creation fails with insufficient capacity
```bash
# Solution: Check Exadata infrastructure capacity
az oracle vmcluster exadata-infrastructure show \
  --exadata-infrastructure-name "<name>" \
  --resource-group "<group>" \
  --location "<location>"
```

**Issue**: SCAN IP addresses unavailable
```bash
# Solution: Verify subnet has available IPs
az network vnet subnet show \
  --vnet-name "<vnet>" \
  --name "<subnet>" \
  --resource-group "<group>"
```

**Issue**: Hostname resolution fails
```bash
# Solution: Verify DNS configuration and time sync
terraform taint azurerm_oracle_vmcluster.primary
terraform apply
```

## 📚 Related Resources

- [Parent Module: infra+vmcluster](../infra+vmcluster/README.md) - Complete infrastructure setup
- [Main Project README](../../README.md) - Project overview
- [Azure Oracle Database Documentation](https://learn.microsoft.com/en-us/azure/oracle/)

## 📞 Support & Maintenance

For issues or questions:
1. Check Azure activity logs for deployment errors
2. Review Terraform state file for resource details
3. Consult Azure Oracle support documentation
4. Contact your cloud infrastructure team

## 📝 License

This module is licensed under the MIT License. See [LICENSE](../../LICENSE) file for details.

---

**Last Updated**: January 2026
**Terraform Version**: ≥ 1.0
**Provider Versions**: azurerm ≥ 3.0, oracle ≥ 1.0

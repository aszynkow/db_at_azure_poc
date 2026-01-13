# DB at Azure - Oracle Database on Microsoft Azure

[![Terraform](https://img.shields.io/badge/Terraform-7B42BC?logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?logo=microsoft-azure&logoColor=white)](https://azure.microsoft.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

A comprehensive Terraform project for deploying Oracle Database infrastructure on Microsoft Azure. This repository contains multiple modules for deploying and managing Oracle Database VM Clusters, Exadata Infrastructure, and database instances.

## 📋 Project Overview

This project provides Terraform configurations to automate the deployment of Oracle Database solutions on Azure, including:

- **Oracle Exadata Infrastructure**: Dedicated compute and storage infrastructure optimized for Oracle Database workloads
- **Oracle Cloud VM Clusters**: High-performance database clusters with flexible compute resources
- **Network Integration**: Secure networking with virtual networks, subnets, and security groups
- **Automated Provisioning**: Complete IaC solutions for repeatable deployments across environments
- **Database Deployments**: Container Databases (CDB) and Pluggable Databases (PDB) on OCI

## 📁 Directory Structure

```
db_at_azure_poc/
├── README.md                             # This file
├── LICENSE                               # Project license
│
├── azure/                                # Microsoft Azure Deployments
│   │
│   ├── infra+vmcluster/                  # Complete Infrastructure and VM Cluster
│   │   ├── README.md                    # Detailed setup and configuration guide
│   │   ├── main.tf                      # Main Terraform configuration
│   │   ├── variables.tf                 # Input variables definitions
│   │   ├── outputs.tf                   # Output definitions
│   │   ├── locals.tf                    # Local variable definitions
│   │   └── vmclusters.tf                # VM cluster specific resources
│   │
│   ├── vmcluster/                        # VM Cluster Only Deployment
│   │   ├── README.md                    # VM cluster specific documentation
│   │   ├── main.tf                      # VM cluster configuration
│   │   ├── variables.tf                 # Input variables
│   │   ├── outputs.tf                   # Output definitions
│   │   └── vmclusters.tf                # VM cluster resources
│   │
│   ├── config/                           # Configuration Files
│   │   ├── environment.json             # Environment configuration
│   │   └── defaults.tfvars              # Default variable values
│   │
│   └── modules/                          # Reusable Terraform Modules
│       ├── networking/                  # Network configuration module
│       ├── security/                    # Security and encryption module
│       └── monitoring/                  # Monitoring and logging module
│
└── ohome+cdb+pdb/                        # OCI Database Home, CDB, and PDB
    ├── README.md                         # Database deployment guide
    ├── provider.tf                       # OCI provider configuration
    ├── database.tf                       # Database resources (OHOME, CDB, PDB)
    ├── variables.tf                      # Input variables definitions
    └── outputs.tf                        # Output definitions
```

## 🚀 Quick Start

### Prerequisites

- **Terraform** ≥ 1.0
- **Azure CLI** installed and configured (`az --version`)
- **Azure Subscription** with billing enabled
- **Appropriate IAM Permissions** for Oracle Database, compute, networking, and storage services
- **SSH Key Pair** for infrastructure access

### Getting Started

1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd db_at_azure_poc
   ```

2. **Choose Your Deployment Module**

   Choose one of the modules below based on your needs:

   - **[Azure infra+vmcluster](azure/infra+vmcluster/README.md)** - Complete Azure infrastructure with Exadata and VM Cluster
   - **[Azure vmcluster](azure/vmcluster/README.md)** - VM Cluster only (requires existing Exadata infrastructure)
   - **[OCI ohome+cdb+pdb](ohome+cdb+pdb/README.md)** - OCI Database Home, Container Database, and Pluggable Databases

3. **Navigate to Your Module**
   ```bash
   # For Azure infrastructure deployments
   cd azure/infra+vmcluster     # or azure/vmcluster
   
   # For OCI database deployments
   cd ohome+cdb+pdb
   ```

4. **Initialize Terraform**
   ```bash
   terraform init
   ```

5. **Configure Variables**
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   # Edit terraform.tfvars with your values
   ```

6. **Plan and Apply**
   ```bash
   terraform plan
   terraform apply
   ```

## 📚 Modules

### 1. Azure infra+vmcluster

**Complete Oracle Database Infrastructure Deployment on Azure**

This module provisions everything needed for a production Oracle Database deployment on Azure:

- Exadata Infrastructure (compute and storage nodes)
- Oracle Cloud VM Cluster
- Virtual Network and subnets
- Security groups and network policies
- Storage accounts and backup infrastructure
- Key Vault for secrets and encryption
- Monitoring and diagnostic logging

**Use this module when you:**
- Deploying Oracle Database on Azure from scratch
- Need complete control over infrastructure and cluster
- Want to deploy in a single coordinated operation
- Building production database environments

📖 **[Full Documentation →](azure/infra+vmcluster/README.md)**

**Key Features:**
- Complete infrastructure provisioning (Exadata + VM Cluster)
- Integrated networking with multi-layer security
- Backup vault and disaster recovery capabilities
- Azure Monitor integration for observability
- Terraform-automated deployment (2-3 hours)

### 2. Azure vmcluster

**Oracle Cloud VM Cluster Configuration on Azure**

This module focuses on VM cluster provisioning and assumes Exadata infrastructure already exists:

- Oracle Cloud VM Cluster deployment
- Grid Infrastructure (GI) configuration
- CPU core and memory allocation
- Hostname and networking setup
- License management

**Use this module when you:**
- Have existing Exadata infrastructure on Azure
- Need to deploy additional VM clusters
- Want to manage clusters separately from infrastructure
- Require flexible compute resource allocation

📖 **[Full Documentation →](azure/vmcluster/README.md)**

**Key Features:**
- Flexible CPU allocation (8-52 cores)
- Configurable memory (64GB-768GB)
- SCAN and VIP management
- Multiple database support
- License type options (BYOL/License Included)

### 3. ohome+cdb+pdb

**Oracle Database Home, Container Database, and Pluggable Databases on OCI**

This module provisions Oracle database instances on OCI infrastructure:

- Database Home (OHOME) deployment
- Container Database (CDB) creation
- Pluggable Database (PDB) provisioning
- TDE (Transparent Data Encryption) configuration
- Backup and recovery settings

**Use this module when you:**
- Have an existing infrastructure ready
- Need to deploy Oracle database instances
- Want to manage multiple PDBs within a CDB
- Require multitenant database architecture

📖 **[Full Documentation →](ohome+cdb+pdb/README.md)**

**Key Features:**
- Database version configuration (19.x, 21.x)
- Multiple pluggable databases support
- TDE wallet encryption
- Automatic backup configuration
- Character set and language customization

## 🏗️ Architecture

This project supports multi-cloud database deployments:

- **Azure Layer** - Exadata Infrastructure with VM Clusters and networking
- **OCI Layer** - Database instances with multitenant architecture
- **Network Layer** - Secure connectivity between cloud providers
- **Security Layer** - IAM, encryption, and compliance controls

### Security Zones & Compartmentalization

Key architecture components:

- **Exadata Infrastructure**: Compute and storage nodes on Azure
- **VM Cluster**: Database compute layer with flexible resource allocation
- **Virtual Network**: Multi-subnet architecture (management, database, backup)
- **Security Groups**: Micro-segmentation and firewall rules
- **Key Vault**: Encryption keys and secrets management
- **Monitoring**: Azure Monitor and diagnostic logging integration

## 🔧 Configuration

Each module uses Terraform variables for customization. Common variables include:

| Variable | Description | Modules | Example |
|----------|-------------|---------|---------|
| `subscription_id` | Azure Subscription ID | All | `12345678-1234-1234-1234-123456789012` |
| `resource_group_name` | Azure Resource Group name | Azure modules | `rg-oracle-eastus` |
| `location` | Azure region | Azure modules | `eastus`, `eastus2` |
| `exadata_infrastructure_name` | Infrastructure name | infra+vmcluster | `prod-exadata-1` |
| `vm_cluster_name` | Cluster identifier | infra+vmcluster, vmcluster | `prod-vm-cluster-1` |
| `cpu_core_count` | CPU cores for cluster | infra+vmcluster, vmcluster | `16`, `32`, `52` |
| `memory_size_gb` | Memory allocation | infra+vmcluster, vmcluster | `256`, `512` |
| `gi_version` | Grid Infrastructure version | vmcluster | `19.0.0.0`, `21.0.0.0` |

See individual module READMEs for complete variable documentation.

## 📋 Deployment Sequence

### Option 1: Azure-First Deployment
1. Deploy **azure/infra+vmcluster** - Creates Exadata and VM Cluster (2-3 hours)
2. Deploy **ohome+cdb+pdb** - Creates databases on VM Cluster (30-60 minutes)

### Option 2: Staged Azure Deployment
1. Deploy **azure/infra+vmcluster** - Complete infrastructure
2. Deploy **azure/vmcluster** additional times for multiple clusters
3. Deploy **ohome+cdb+pdb** on each cluster as needed

## ⚠️ Important Considerations

### Deployment Duration
- **azure/infra+vmcluster**: 2-3 hours (Exadata 60-90 min + VM Cluster 60-90 min)
- **azure/vmcluster**: 1-2 hours
- **ohome+cdb+pdb**: 30-60 minutes

### Cost Implications
- **Exadata Infrastructure**: $0.60-$1.00 per OCPU/hour
- **VM Cluster**: $0.30-$0.50 per OCPU/hour
- **Storage**: $0.10-$0.50 per GB/month
- **Networking**: Variable based on data transfer

### Capacity Planning
- **CPU**: Plan for 60-70% utilization maximum
- **Memory**: Reserve 20% for system overhead
- **Storage**: Plan for 2-3x growth over 3 years
- **Network**: Plan for traffic patterns and growth

## 🔄 Day-2 Operations

### Scaling Resources

```bash
# Scale VM Cluster CPU cores
cd azure/vmcluster
terraform apply -var="cpu_core_count=48"
```

### Updating Infrastructure

```bash
# Update Grid Infrastructure version
terraform apply -var="gi_version=21.0.0.0"

# Modify network configuration
terraform apply
```

### Monitoring & Maintenance

```bash
# View infrastructure status
terraform output

# Check Azure resources
az oracle exadata-infrastructure list --resource-group "<rg-name>"
```

## 🐛 Troubleshooting

### Common Issues

**Issue**: Azure quota exceeded
```bash
# Check current quota
az vm list-usage --location "eastus"

# Request increase via Azure Portal or support
```

**Issue**: Exadata provisioning timeout
```bash
# Check infrastructure status
az oracle exadata-infrastructure show --name "prod-exadata-1" \
  --resource-group "rg-oracle-eastus" --location "eastus"
```

**Issue**: Terraform validation failures
```bash
# Validate configuration
terraform validate

# Format code
terraform fmt -recursive

# Check syntax
terraform plan
```

## 📚 Related Resources

- [Azure Terraform Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Oracle Azure Database Services](https://learn.microsoft.com/en-us/azure/oracle/)
- [Exadata Cloud at Customer](https://docs.oracle.com/en/cloud/paas/exadata-cloud-at-customer/)
- [Azure Networking Best Practices](https://learn.microsoft.com/en-us/azure/virtual-network/concepts-and-best-practices)
- [Azure Security Center](https://learn.microsoft.com/en-us/azure/security-center/)

## 📞 Support & Maintenance

For assistance:
1. Review Azure activity logs: `az monitor activity-log list`
2. Check Terraform state: `terraform show`
3. Verify Azure CLI: `az account show`
4. Review individual module documentation
5. Contact Azure Oracle support team

## 📝 License

This project is licensed under the MIT License. See [LICENSE](LICENSE) file for details.

---

**Last Updated**: January 2026
**Terraform Version**: ≥ 1.0
**Provider Versions**: azurerm ≥ 3.0, oracle ≥ 1.0
**Azure Region Support**: All public Azure regions

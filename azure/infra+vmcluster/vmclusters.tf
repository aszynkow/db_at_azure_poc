# Known Issue - https://docs.oracle.com/en-us/iaas/odexa/odexa-troubleshooting-and-known-issues-exadata-services.html
resource "time_sleep" "wait_after_deletion" {
  destroy_duration = var.destroy_duration
  #depends_on = [module.azurerm_exadata_infra, module.oci-network-dns[0].oci_dns_view]
}

module "azurerm_exadata_vmc" {
  
  source  = "../modules/azurerm-ora-exadata-vmc"

  # VM Cluster details
  ##resource_group_name               = module.azure-resource-grp.resource_group_name
  resource_group_name               = local.resource_group_name
  location                          = local.az_region
  cloud_exadata_infrastructure_id   = module.azurerm_exadata_infra.resource_id
  cloud_exadata_infrastructure_name = module.azurerm_exadata_infra.resource.name
  cluster_name                      = local.vm_cluster_name
  hostname                          = local.vm_cluster_hostname

  time_zone                         = local.vm_cluster_time_zone
  license_model                     = local.vm_cluster_license_model
  gi_version                        = local.vm_cluster_gi_version
  ssh_public_keys                   = local.vm_cluster_ssh_public_keys

  # Networking
  ##vnet_id                         = module.avm_network.resource_id
  vnet_id                           = local.vm_cluster_vnet_id
  ##subnet_id                       = data.azurerm_subnet.delegated_subnet.id
  subnet_id                         = local.vm_cluster_subnet_id

  backup_subnet_cidr                = local.vm_cluster_backup_subnet_cidr
  domain                            = local.vm_cluster_domain
  zone_id                           = local.vm_cluster_oci_zone_id

  # VM Cluster allocation
  cpu_core_count                    = local.vm_cluster_cpu_core_count
  memory_size_in_gbs                = local.vm_cluster_memory_size_in_gbs
  dbnode_storage_size_in_gbs        = local.vm_cluster_db_node_storage_size_in_gbs

  # Exadata storage
  data_storage_size_in_tbs          = local.vm_cluster_data_storage_size_in_tbs
  data_storage_percentage           = local.vm_cluster_data_storage_percentage
  is_local_backup_enabled           = local.vm_cluster_is_local_backup_enabled
  is_sparse_diskgroup_enabled       = local.vm_cluster_is_sparse_diskgroup_enabled

  # Diagnostics Collection
  is_diagnostic_events_enabled      = local.vm_cluster_data_collection_options_is_diagnostics_events_enabled
  is_health_monitoring_enabled      = local.vm_cluster_data_collection_options_is_health_monitoring_enabled
  is_incident_logs_enabled          = local.vm_cluster_data_collection_options_is_incident_logs_enabled

  tags                              = local.az_tags
  # depends_on = [time_sleep.wait_after_deletion]
  # depends_on = [module.azurerm_exadata_infra, module.avm_network, module.azure-resource-grp, module.oci-network-dns, time_sleep.wait_after_deletion]
  depends_on = [
    time_sleep.wait_after_deletion,
    module.azurerm_exadata_infra
  ]
}
locals {
  env_specific_config = jsondecode(file("${path.root}/${var.env_specific_config}")).input_parameters
  az_region                                 = local.env_specific_config.az_region
  az_zone                                   = local.env_specific_config.az_zone
  exadata_infrastructure_name               = "${local.env_specific_config.exadata_infrastructure_name}"
  exadata_infrastructure_compute_count      = local.env_specific_config.exadata_infrastructure_compute_count
  exadata_infrastructure_storage_count      = local.env_specific_config.exadata_infrastructure_storage_count
  exadata_infrastructure_shape              = local.env_specific_config.exadata_infrastructure_shape
  exadata_infrastructure_maintenance_window = local.env_specific_config.exadata_infrastructure_maintenance_window
  exadata_infra_databaseServerType          = local.env_specific_config.exadata_infra_databaseServerType
  exadata_infra_storageServerType           = local.env_specific_config.exadata_infra_storageServerType
  az_tags                                   = local.env_specific_config.common_tags
  resource_group_name                       = local.env_specific_config.resource_group

  vm_cluster_name                           = local.env_specific_config.cluster_name 

  vm_cluster_hostname                       = local.env_specific_config.cluster_hostname
  vm_cluster_time_zone                      = local.env_specific_config.cluster_time_zone

  vm_cluster_license_model                             = local.env_specific_config.cluster_license_model
  vm_cluster_gi_version                                = local.env_specific_config.cluster_gi_version
  vm_cluster_ssh_public_keys                           = local.env_specific_config.cluster_ssh_public_keys

  vm_cluster_vnet_id = local.env_specific_config.vnetID
  vm_cluster_subnet_id = local.env_specific_config.subnetID
  vm_cluster_backup_subnet_cidr = local.env_specific_config.cluster_backup_subnet_cidr
  vm_cluster_domain                                    = local.env_specific_config.cluster_domain
  vm_cluster_oci_zone_id                               = local.env_specific_config.cluster_oci_zone_id 
  vm_cluster_cpu_core_count                            = local.env_specific_config.cluster_cpu_core_count
  vm_cluster_memory_size_in_gbs                        = local.env_specific_config.cluster_memory_size_in_gbs
  vm_cluster_db_node_storage_size_in_gbs               = local.env_specific_config.cluster_db_node_storage_size_in_gbs
  vm_cluster_data_storage_size_in_tbs                  = local.env_specific_config.cluster_data_storage_size_in_tbs
  vm_cluster_data_storage_percentage                   = local.env_specific_config.cluster_data_storage_percentage
  vm_cluster_is_local_backup_enabled                   = local.env_specific_config.cluster_is_local_backup_enabled
  vm_cluster_is_sparse_diskgroup_enabled               = local.env_specific_config.cluster_is_sparse_diskgroup_enabled
  vm_cluster_data_collection_options_is_diagnostics_events_enabled = local.env_specific_config.cluster_data_collection_options_is_diagnostics_events_enabled
  vm_cluster_data_collection_options_is_health_monitoring_enabled = local.env_specific_config.cluster_data_collection_options_is_health_monitoring_enabled
  vm_cluster_data_collection_options_is_incident_logs_enabled = local.env_specific_config.cluster_data_collection_options_is_incident_logs_enabled



}
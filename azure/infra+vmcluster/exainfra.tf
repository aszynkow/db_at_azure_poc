module "azurerm_exadata_infra" {
  source  = "../modules/azurerm-ora-exadata-infra" 
  # depends_on = [ module.azure-resource-grp ]
  
  # Mandatory
  location                             = local.az_region
  name                                 = local.exadata_infrastructure_name
  resource_group_name                  = local.resource_group_name
  zone                                 = local.az_zone
  compute_count                        = local.exadata_infrastructure_compute_count
  storage_count                        = local.exadata_infrastructure_storage_count

  # Optional
  shape                                = local.exadata_infrastructure_shape
  tags                                 = local.az_tags
  maintenance_window                   = local.exadata_infrastructure_maintenance_window
  database_server_type                 = local.exadata_infra_databaseServerType
  storage_server_type                  = local.exadata_infra_storageServerType

}
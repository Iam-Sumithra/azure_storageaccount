resource_group_name      = "UTNATRG01"
location                 = "southeastasia"
storage_account_name     = "3vgeonadsa01"
account_tier             = "Standard"
account_replication_type = "LRS"
access_tier              = "Hot"
public_network_access    = "yes"
private_endpoint         = "no"
// storage_access = [
//   {
//     Vnet            = ""
//     subnet = ""
//   },
//   {
//     vnet            = ""
//     subnet = ""
//   }
// ]
service                 = "file"
private_endpoint_vnet   = "NEUSW2D_VNET_SYSADMIN"
private_endpoint_subnet = "NEUSW2D_SUBNET_SYSADMIN_02"
pep_vnet_rg_name        = "NEUSW2DRG01"
 
tags = {
  "Enclave"             = "BIAP"
  "Environment"         = "Dev"
  "Application"         = "Automation"
  "Compliance  "        = "Yes"
  "Team"                = "MIS IO Systems"
  "Protection"          = "Standard"
  "ARMTemplate"         = "Terraform"
  "DataClassification"  = "Confidential"
  "Backup"              = "No"
  "CreatedByServiceNow" = "RITM12345"
 
}
 
#---Resouorce group------------------
data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}
 
data "azurerm_subnet" "subnet" {
  for_each = {
    for idx, subnet in var.network_rules :
    idx => subnet
  }
 
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.vnet_rg
}
 
locals {
  allowed_subnet_ids = [
    for subnet in data.azurerm_subnet.subnet :
    subnet.id
  ]
}
resource "azurerm_storage_account" "storage_account" {
  name                            = var.storage_account_name
  location                        = data.azurerm_resource_group.rg.location
  resource_group_name             = data.azurerm_resource_group.rg.name
  account_tier                    = var.account_tier
  account_replication_type        = var.account_replication_type
  access_tier                     = var.account_tier == "Premium" ? null : var.access_tier
  min_tls_version                 = var.tls_ver
  account_kind                    = var.account_kind
  public_network_access_enabled   = true
  allow_nested_items_to_be_public = false
  network_rules {
    default_action = "Deny"
    bypass         = ["AzureServices"]
    # Only set subnet IDs when public access is enabled
    virtual_network_subnet_ids = var.public_network_access ? local.allowed_subnet_ids : null
  }
  // blob_properties {
  //   delete_retention_policy {
  //     days = 7
  //   }
  //   container_delete_retention_policy {
  //     days = 7
  //   }
  // }
  dynamic "blob_properties" {
    for_each = contains(["StorageV2", "BlockBlobStorage"], var.account_kind) ? [1] : []
    content {
      delete_retention_policy {
        days = 7
      }
      container_delete_retention_policy {
        days = 7
      }
    }
  }
  # File share soft delete
  // dynamic "share_properties" {
  //   for_each = var.account_kind != "BlockBlobStorage" ? [1] : []
  //   content {
  //     retention_policy {
  //       days = 7
  //     }
  //   }
  //}
  tags = var.tags
}
 
####Modules##################
module "storage_private_endpoint" {
  providers = {
    azurerm      = azurerm      # env-based default
    azurerm.prod = azurerm.prod # forced PROD for DNS
  }
  count               = var.private_endpoint == "Yes" ? 1 : 0
  source              = "./modules/private-endpoint"
  storage_account_id  = azurerm_storage_account.storage_account.id
  storage_name        = var.storage_account_name
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  pe_vnet_name        = var.pe_vnet_name
  pe_subnet_name      = var.pe_subnet_name
  pe_vnet_rg_name     = var.pe_vnet_rg_name
  sa_service          = var.sa_service
  tags                = var.pe_tags
}
 
output "created_storage_account_name" {
  value = azurerm_storage_account.storage_account.name
}
output "storage_private_endpoint_ip" {
  value = length(module.storage_private_endpoint) > 0 ? module.storage_private_endpoint[0].storage_private_endpoint_ip : null
}
output "storage_private_endpoint_fqdn" {
  value = length(module.storage_private_endpoint) > 0 ? module.storage_private_endpoint[0].storage_private_endpoint_fqdn : null
}
 
 
 
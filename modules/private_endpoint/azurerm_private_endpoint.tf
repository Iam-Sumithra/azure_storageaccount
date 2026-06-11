###private endpoint creation#####
terraform {
  required_providers {
    azurerm = {
      source                = "hashicorp/azurerm"
      configuration_aliases = [azurerm.prod]
    }
  }
}
 
locals {
  private_dns_zone_map = {
    blob  = "privatelink.blob.core.windows.net"
    file  = "privatelink.file.core.windows.net"
    queue = "privatelink.queue.core.windows.net"
    table = "privatelink.table.core.windows.net"
  }
 
  #private_dns_zone_name = lookup(local.private_dns_zone_map,var.service,null)
  private_dns_zone_name = local.private_dns_zone_map[var.sa_service]
  dns_link_name         = replace(local.private_dns_zone_name, ".", "-")
}
 
data "azurerm_private_dns_zone" "dns" {
  provider            = azurerm.prod
  name                = local.private_dns_zone_name
  resource_group_name = "idn"
}
 
data "azurerm_subnet" "subnet" {
  name                 = var.pe_subnet_name
  virtual_network_name = var.pe_vnet_name
  resource_group_name  = var.pe_vnet_rg_name
}
 
data "azurerm_virtual_network" "vnet" {
  name                = var.pe_vnet_name
  resource_group_name = var.pe_vnet_rg_name
}
 
resource "azurerm_private_endpoint" "pep" {
  name                          = "${var.storage_name}_PE01"
  location                      = var.location
  resource_group_name           = var.resource_group_name
  subnet_id                     = data.azurerm_subnet.subnet.id
  custom_network_interface_name = "${var.storage_name}_PE01-nic"
 
  private_service_connection {
    name                           = "${var.storage_name}_PE01"
    private_connection_resource_id = var.storage_account_id
    subresource_names              = [var.sa_service]
    is_manual_connection           = false
  }
 
  private_dns_zone_group {
    name                 = "default"
    private_dns_zone_ids = [data.azurerm_private_dns_zone.dns.id]
  }
  tags = var.tags
}
 
data "azurerm_network_interface" "pe_nic" {
  name                = azurerm_private_endpoint.pep.network_interface[0].name
  resource_group_name = azurerm_private_endpoint.pep.resource_group_name
  depends_on = [
    azurerm_private_endpoint.pep
  ]
}
 
output "storage_private_endpoint_ip" {
  description = "Private IP of the Storage Account Private Endpoint"
  value       = data.azurerm_network_interface.pe_nic.private_ip_address
}
 
output "storage_private_endpoint_fqdn" {
  value = "${var.storage_name}.${local.private_dns_zone_map[var.sa_service]}"
}
 
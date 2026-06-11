terraform {
  required_version = ">= 1.10"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.26.0"
    }
  }
  backend "azurerm" {
    subscription_id      = "5"
    resource_group_name  = "1"
    storage_account_name = "1"
    container_name       = "terraform-state"
    #key                  = "azure-vm-name.{var.name}.{var.zone_name}.tfstate"
    use_msi          = true
    use_azuread_auth = true
  }
}
provider "azurerm" {
  features {
    storage {
      data_plane_available = false
    }
  }
  use_msi                         = true
  subscription_id                 = var.subscription_map[var.tags["Environment"]]
  resource_provider_registrations = "none"
}
 
provider "azurerm" {
  alias           = "prod"
  subscription_id = "34f"
  features {}
}
 
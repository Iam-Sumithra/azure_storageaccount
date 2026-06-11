variable "resource_group_name" {
  description = "Resource Group name"
  type        = string
  default     = ""
}
variable "account_tier" {
  type        = string
  description = "Storage account performance tier."
  default     = "Standard"
}
variable "account_kind" {
  type        = string
  description = "Storage account performance tier."
  default     = ""
}
variable "account_replication_type" {
  type        = string
  description = "Replication strategy for the storage account."
  default     = "LRS"
}
variable "tls_ver" {
  type        = string
  description = "minimun tls version is 1.2"
  default     = "TLS1_2"
}
variable "tags" {
  type = map(string)
}
variable "storage_account_name" {
  description = "Storage account name"
  type        = string
  default     = ""
}
variable "access_tier" {
  type        = string
  description = "Blob access tier for the storage account (for Blob workloads)."
  default     = "Hot"
}
variable "public_network_access" {
  type        = bool
  description = "Whether public network access is allowed for the storage account"
  default     = "false"
}
variable "network_rules" {
  type = list(object({
    vnet_name   = string
    subnet_name = string
    vnet_rg     = string
  }))
}
variable "private_endpoint" {
  type        = string
  description = "Whether to create a Private Endpoint for the specified service (Yes/No)."
  default     = "No"
}
variable "sa_service" {
  type        = string
  description = "Target service for the Private Endpoint (e.g., blob, file, dfs, queue, table)."
  default     = ""
}
// ############################################
// # Networking for Private Endpoint
// ############################################
 
variable "pe_vnet_name" {
  type        = string
  description = "Name of the VNet where the Private Endpoint will be created (if enabled)."
  default     = ""
}
variable "pe_subnet_name" {
  type        = string
  description = "Name of the subnet within the VNet for the Private Endpoint."
  default     = ""
}
variable "pe_vnet_rg_name" {
  type        = string
  description = "Resource group name that contains the Private Endpoint VNet."
  default     = ""
}
variable "pe_tags" {
  type = map(string)
}
variable "subscription_map" {
  description = "Map of subscription ID's for environment"
  type        = map(string)
  default = {
    "PROD" = "4f"
    "DEV"  = "0980e"
    "TEST" = "980e"
  }
}
 
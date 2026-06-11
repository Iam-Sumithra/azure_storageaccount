variable "sa_service" {
  type        = string
  description = "Target service for the Private Endpoint (e.g., blob, file, dfs, queue, table)."
  default     = "file"
}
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
variable "storage_name" {
  description = "Storage account name"
  type        = string
  default     = ""
}
variable "storage_account_id" {
  description = "Storage account id"
  type        = string
  default     = ""
}
variable "location" {
  description = "resource grouo location"
  type        = string
  default     = ""
}
variable "resource_group_name" {
  description = "resource group name"
  type        = string
  default     = ""
}
variable "tags" {
  type = map(string)
}
 
 
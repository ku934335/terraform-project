variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the EXISTING resource group to deploy into"
  type        = string
}

variable "vnet_name" {
  description = "Name of the EXISTING virtual network"
  type        = string
}

variable "subnet_name" {
  description = "Name of the EXISTING subnet"
  type        = string
}

variable "vm_names" {
  description = "Names of the virtual machines to create (one VM per entry)"
  type        = list(string)
  default     = ["vm-demo"]
}

variable "vm_size" {
  description = "Size/SKU of the virtual machine"
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Admin password for the VM"
  type        = string
  sensitive   = true
}

variable "image_publisher" {
  description = "Marketplace image publisher"
  type        = string
  default     = "Canonical"
}

variable "image_offer" {
  description = "Marketplace image offer"
  type        = string
  default     = "0001-com-ubuntu-server-jammy"
}

variable "image_sku" {
  description = "Marketplace image SKU"
  type        = string
  default     = "22_04-lts-gen2"
}

variable "image_version" {
  description = "Marketplace image version"
  type        = string
  default     = "latest"
}

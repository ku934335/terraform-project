##############################################
# variables.tf
# This file holds all the "input values" for our
# Terraform script, so we don't hardcode anything
# inside main.tf. Makes the code reusable.
##############################################

variable "resource_group_name" {
  description = "Name of the Azure Resource Group"
  type        = string
  default     = "rg-demo-vm"
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
  default     = "westus3"
}

variable "vnet_address_space" {
  description = "Address space for the Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_address_prefix" {
  description = "Address prefix for the Subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "vm_count" {
  description = "Number of VMs to create"
  type        = number
  default     = 1
}

variable "vm_name" {
  description = "Name of the Virtual Machine"
  type        = string
  default     = "vm-demo"
}

variable "vm_size" {
  description = "Size (SKU) of the Virtual Machine"
  type        = string
  default     = "Standard_D2alds_v6"
}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  type      = string
  sensitive = true
}

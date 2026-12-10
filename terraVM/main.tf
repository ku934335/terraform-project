##############################################
# Terraform script to create a Linux VM in Azure
# Written with simple comments so each block is
# easy to follow — good for interview prep too.
##############################################

# 1. Tell Terraform which provider (cloud) we are using
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

# 2. Configure the Azure provider
provider "azurerm" {
  features {}
}

##############################################
# 3. Create a Resource Group
# Think of this as a folder that holds all
# related Azure resources together.
##############################################
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

##############################################
# 4. Create a Virtual Network (VNet)
# This is the private network your VM will live in.
##############################################
resource "azurerm_virtual_network" "vnet" {
  name                = "vnet-demo"
  address_space       = var.vnet_address_space
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}

##############################################
# 5. Create a Subnet inside the VNet
# A subnet is a smaller section of the network.
##############################################
resource "azurerm_subnet" "subnet" {
  name                 = "subnet-demo"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = var.subnet_address_prefix
}

##############################################
# 6. Create a Public IP
# This lets you connect to the VM from the internet
# (e.g. using SSH).
##############################################
resource "azurerm_public_ip" "public_ip" {
  count               = var.vm_count  # creates one Public IP per VM
  name                = "pip-demo-vm-${count.index}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
}

##############################################
# 7. Create a Network Security Group (NSG)
# This acts like a firewall — it controls what
# traffic is allowed in and out of the VM.
##############################################
resource "azurerm_network_security_group" "nsg" {
  name                = "nsg-demo-vm"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  security_rule {
    name                       = "AllowSSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

##############################################
# 8. Create a Network Interface Card (NIC)
# This connects the VM to the network and the
# public IP we created above.
##############################################
resource "azurerm_network_interface" "nic" {
  count               = var.vm_count  # creates one NIC per VM
  name                = "nic-demo-vm-${count.index}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.public_ip[count.index].id
  }
}

##############################################
# 9. Link the NSG to the NIC
# This makes sure the firewall rules apply to
# this specific VM's network interface.
##############################################
resource "azurerm_network_interface_security_group_association" "nsg_assoc" {
  count                     = var.vm_count  # link NSG to each NIC
  network_interface_id     = azurerm_network_interface.nic[count.index].id
  network_security_group_id = azurerm_network_security_group.nsg.id
}

##############################################
# 10. Finally — create the Virtual Machine
##############################################
resource "azurerm_linux_virtual_machine" "vm" {
  count               = var.vm_count  # this is what creates multiple VMs
  name                = "${var.vm_name}-${count.index}"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  size                = var.vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password
  disable_password_authentication = false

  network_interface_ids = [
    azurerm_network_interface.nic[count.index].id,
  ]


  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
  publisher = "almalinux"
  offer     = "almalinux-x86_64"
  sku       = "9-gen2"
  version   = "latest"
}
}

##############################################
# 11. Output the Public IP after creation
# so you know how to connect to the VM.
##############################################
output "public_ip_addresses" {
  value = azurerm_public_ip.public_ip[*].ip_address  # [*] means "all of them"
}

##############################################
# terraform.tfvars
# This is where you set your own values.
# Terraform automatically loads this file, so
# you don't need to pass -var flags manually.
##############################################

resource_group_name   = "rg-demo-vm"
location               = "westus3"
vnet_address_space     = ["10.0.0.0/16"]
subnet_address_prefix  = ["10.0.1.0/24"]
vm_count               = 1
vm_name                = "vm-demo"
vm_size                = "Standard_D2alds_v6"
admin_username          = "azureuser"
admin_password          = "Hitech@12345"

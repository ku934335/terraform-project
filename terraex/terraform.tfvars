subscription_id      = "1e25e627-6593-4fe1-9ea2-a54385fb093e"

# Must match your EXISTING resources exactly (case-sensitive)
resource_group_name  = "rg-demo-vm"
vnet_name            = "vnet-demo"
subnet_name          = "subnet-demo"

vm_names             = ["vm-demo"]
vm_size              = "Standard_B2ats_v2"
admin_username       = "azureuser"
admin_password       = "ChangeMe123!"

# Image defaults to Ubuntu 22.04; override here if you want a different OS,
# e.g. AlmaLinux 9:
# image_publisher = "almalinux"
# image_offer     = "almalinux-x86_64"
# image_sku       = "9-gen2"
# image_version   = "latest"

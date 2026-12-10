output "resource_group_name" {
  description = "Name of the (existing) resource group used"
  value       = data.azurerm_resource_group.rg.name
}

output "vnet_name" {
  description = "Name of the (existing) virtual network used"
  value       = data.azurerm_virtual_network.vnet.name
}

output "subnet_id" {
  description = "ID of the (existing) subnet used"
  value       = data.azurerm_subnet.subnet.id
}

output "vm_names" {
  description = "Names of the created virtual machines"
  value       = [for vm in azurerm_linux_virtual_machine.vm : vm.name]
}

output "public_ip_addresses" {
  description = "Public IP addresses of the VMs, keyed by VM name"
  value       = { for name, ip in azurerm_public_ip.pip : name => ip.ip_address }
}

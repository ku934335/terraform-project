
# 1. Create a Resource Group
# Think of this as a folder that holds all
# related Azure resources together.
##############################################

resource "azurerm_resource_group" "aks" {
  name     = var.resource_group_name
  location = var.location
}

# 2. Create a Kubernetes Cluster
##############################################

resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.cluster_name
  location            = azurerm_resource_group.aks.location
  resource_group_name = azurerm_resource_group.aks.name
  dns_prefix          = var.dns_prefix
  kubernetes_version  = var.kubernetes_version
  sku_tier            = var.sku_tier

  default_node_pool {
    name            = var.node_pool_name
    node_count      = var.node_count
    vm_size         = var.node_vm_size
    os_disk_size_gb = var.os_disk_size_gb
  }

  # Azure creates and manages the identity for the cluster
  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = var.network_plugin
    service_cidr   = var.service_cidr
    dns_service_ip = var.dns_service_ip
  }
}

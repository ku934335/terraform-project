# Values for the variables defined in variables.tf
# Change these for each environment (dev / test / prod)

subscription_id     = "adadfb9a-23c0-4c14-b295-afe16befcaa8" # replace with your subscription id
resource_group_name = "testorg"
location            = "Westus3"

cluster_name       = "aks-dev-01"
dns_prefix         = "aksdev01"
kubernetes_version = null # null = Azure default version
sku_tier           = "Free"

# Default node pool
node_pool_name  = "system"
node_count      = 2
node_vm_size    = "Standard_F2as_v6"
os_disk_size_gb = 50

# Networking
network_plugin = "azure"
service_cidr   = "10.240.0.0/16"
dns_service_ip = "10.240.0.10"



# Only the variable definitions live here.
# The actual values are in terraform.tfvars

variable "subscription_id" {
  description = "Azure subscription ID where AKS will be created"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group for the AKS cluster"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "Westus3"
}

variable "cluster_name" {
  description = "Name of the AKS cluster"
  type        = string
}

variable "dns_prefix" {
  description = "DNS prefix for the AKS API server"
  type        = string
}

variable "kubernetes_version" {
  description = "Kubernetes version. Leave null to use the Azure default"
  type        = string
  default     = null
}

variable "sku_tier" {
  description = "AKS tier: Free or Standard"
  type        = string
  default     = "Free"
}

# ---------- Default (system) node pool ----------

variable "node_pool_name" {
  description = "Name of the default node pool (lowercase letters and numbers only)"
  type        = string
  default     = "system"
}

variable "node_count" {
  description = "Number of nodes in the default node pool"
  type        = number
  default     = 2
}

variable "node_vm_size" {
  description = "VM size of the worker nodes"
  type        = string
  default     = "Standard_F2as_v6"
}

variable "os_disk_size_gb" {
  description = "OS disk size of each node in GB"
  type        = number
  default     = 50
}

# ---------- Networking ----------

variable "network_plugin" {
  description = "Network plugin: azure or kubenet"
  type        = string
  default     = "azure"
}

variable "service_cidr" {
  description = "IP range for Kubernetes services (must not overlap with your VNet)"
  type        = string
  default     = "10.240.0.0/16"
}

variable "dns_service_ip" {
  description = "DNS service IP (must be inside service_cidr)"
  type        = string
  default     = "10.240.0.10"
}


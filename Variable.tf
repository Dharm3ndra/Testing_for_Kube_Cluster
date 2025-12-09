variable "location" {
  description = "Azure region for resources"
  default     = "East US"
}

variable "dns_prefix" {
  description = "DNS prefix for AKS"
  default     = "k8scluster"
}

variable "node_count" {
  description = "Number of nodes in the default pool"
  default     = 1
}

variable "vm_size" {
  description = "VM size for nodes"
  default     = "Standard_DS2_v2"
}

output "kube_config" {
  value     = azurerm_kubernetes_cluster.kubernetes_project.kube_config_raw
  sensitive = true
}


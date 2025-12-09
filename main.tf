resource "azurerm_resource_group" "k8s_rg" {
  name     = "Kube_cluster_for_project"
  location = var.location
}

resource "azurerm_kubernetes_cluster" "kubernetes_project" {
  name                = "kubernetes"
  location            = azurerm_resource_group.k8s_rg.location
  resource_group_name = azurerm_resource_group.k8s_rg.name
  dns_prefix          = var.dns_prefix

    default_node_pool {
        name       = "agentpool"
        node_count = var.node_count
        vm_size    = "Standard_D2s_v3"
    }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin = "azure"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "System_Pool" {
  name                  = "np01"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.kubernetes_project.id
  vm_size               = "Standard_D2s_v3"
  node_count            = var.node_count
  mode                  = "System"
  
}


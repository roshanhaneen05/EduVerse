resource "azurerm_container_registry" "this" {
  name                = var.acr_name
  resource_group_name = var.resource_group_name
  location            = var.location
  sku                 = var.acr_sku
  admin_enabled       = false
}

resource "azurerm_kubernetes_cluster" "this" {
  name                = var.aks_cluster_name
  location            = var.location
  resource_group_name = var.resource_group_name
  dns_prefix          = var.aks_dns_prefix
  kubernetes_version  = var.kubernetes_version
  sku_tier            = "Free"

  default_node_pool {
    name            = "nodepool1"
    node_count      = var.aks_node_count
    vm_size         = var.aks_vm_size
    max_pods        = 250
    os_disk_size_gb = 128
    os_disk_type    = "Managed"
    os_sku          = "Ubuntu"
    type            = "VirtualMachineScaleSets"
    scale_down_mode = "Delete"

    upgrade_settings {
      max_surge = "10%"
    }
  }

  linux_profile {
    admin_username = "azureuser"

    ssh_key {
      key_data = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQDRJF5sTaAMQOAV5YB1eSpfBwaC8tGnsF9ucPqkOAae2u+xNSbD3ITCktzW4TMdrB8xcPMNcNC2eHPlCiI70vkt/cXFDNzH3EJjkQ9rPrvYvcTfF7ougQSM0a0LaHhOYmFqEq8+DQ7VwoGD/tNgCj/EovRZtUpcVwigc3xDQYrdM2tBfYyyd51vpAOyEgWCAZO3OTE80h7xDbeLKTktkNBvqhqXKDe6bhpN4EeDGGaj67Jrd15bO+ytRi+4i0lBKsENjgU3MTOW/qmwekCJr+0mFn8uwK202NheQP67aMyhJbnRxEuRRKYURTyb4WAoVmKoS1/99qKibDxX7HQxo4m9"
    }
  }
  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    pod_cidr            = "10.244.0.0/16"
    service_cidr        = "10.0.0.0/16"
    dns_service_ip      = "10.0.0.10"
    load_balancer_sku   = "standard"
    outbound_type       = "loadBalancer"
  }

  web_app_routing {
    default_nginx_controller = "None"
    dns_zone_ids             = []
  }
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = azurerm_container_registry.this.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
  principal_type       = "ServicePrincipal"

  depends_on = [azurerm_kubernetes_cluster.this]
}

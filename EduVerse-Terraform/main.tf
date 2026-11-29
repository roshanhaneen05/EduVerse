# Manage the existing EduVerse production AKS cluster and ACR.
module "aks-acr" {
  source = "./modules/aks-acr"

  resource_group_name = var.resource_group_name
  location            = var.location
  aks_cluster_name    = var.aks_cluster_name
  aks_dns_prefix      = var.aks_dns_prefix
  kubernetes_version  = var.kubernetes_version
  aks_node_count      = var.aks_node_count
  aks_vm_size         = var.aks_vm_size
  acr_name            = var.acr_name
  acr_sku             = var.acr_sku
}

resource "azurerm_postgresql_flexible_server" "this" {
  name                = "eduverse-pg-34614"
  resource_group_name = var.resource_group_name
  location            = var.location
  version             = "16"
  administrator_login = "eduverseadmin"
  sku_name            = "B_Standard_B1ms"
  zone                = "2"

  storage_mb                    = 32768
  storage_tier                  = "P4"
  auto_grow_enabled             = false
  backup_retention_days         = 7
  geo_redundant_backup_enabled  = false
  public_network_access_enabled = true

  authentication {
    active_directory_auth_enabled = false
    password_auth_enabled         = true
  }
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "allow_aks_egress" {
  name             = "allow-aks-egress"
  server_id        = azurerm_postgresql_flexible_server.this.id
  start_ip_address = "52.246.131.202"
  end_ip_address   = "52.246.131.202"
}

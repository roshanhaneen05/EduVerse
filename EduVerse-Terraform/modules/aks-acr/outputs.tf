output "acr_name" {
  description = "Name of the EduVerse Azure Container Registry."
  value       = azurerm_container_registry.this.name
}

output "acr_id" {
  description = "Azure resource ID of the EduVerse Container Registry."
  value       = azurerm_container_registry.this.id
}

output "acr_login_server" {
  description = "Login server hostname for the EduVerse Container Registry."
  value       = azurerm_container_registry.this.login_server
}

output "aks_cluster_name" {
  description = "Name of the EduVerse Azure Kubernetes Service cluster."
  value       = azurerm_kubernetes_cluster.this.name
}

output "aks_cluster_id" {
  description = "Azure resource ID of the EduVerse AKS cluster."
  value       = azurerm_kubernetes_cluster.this.id
}

output "aks_kubelet_identity_object_id" {
  description = "Microsoft Entra object ID of the AKS kubelet managed identity."
  value       = azurerm_kubernetes_cluster.this.kubelet_identity[0].object_id
}
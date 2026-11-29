output "resource_group_name" {
  description = "Name of the existing EduVerse production resource group."
  value       = var.resource_group_name
}

output "location" {
  description = "Azure region of the EduVerse production resources."
  value       = var.location
}

output "aks_cluster_name" {
  description = "Name of the EduVerse Azure Kubernetes Service cluster."
  value       = module.aks-acr.aks_cluster_name
}

output "aks_cluster_id" {
  description = "Resource ID of the EduVerse AKS cluster."
  value       = module.aks-acr.aks_cluster_id
}

output "acr_name" {
  description = "Name of the EduVerse Azure Container Registry."
  value       = module.aks-acr.acr_name
}

output "acr_login_server" {
  description = "Login server hostname of the EduVerse Azure Container Registry."
  value       = module.aks-acr.acr_login_server
}

output "acr_id" {
  description = "Resource ID of the EduVerse Container Registry."
  value       = module.aks-acr.acr_id
}

output "aks_kubelet_identity_object_id" {
  description = "Object ID of the AKS kubelet managed identity."
  value       = module.aks-acr.aks_kubelet_identity_object_id
}

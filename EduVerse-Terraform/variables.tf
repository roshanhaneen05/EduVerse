variable "project_name" {
  type        = string
  description = "Application project name."
}

variable "environment" {
  type        = string
  description = "Deployment environment."
}

variable "location" {
  type        = string
  description = "Azure region."
}

variable "resource_group_name" {
  type        = string
  description = "Existing production resource group."
}

variable "aks_cluster_name" {
  type        = string
  description = "Existing AKS cluster name."
}

variable "acr_name" {
  type        = string
  description = "Existing Azure Container Registry name."
}

variable "aks_dns_prefix" {
  type        = string
  description = "Existing AKS DNS prefix."
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version."
}

variable "aks_node_count" {
  type        = number
  description = "AKS node count."
}

variable "aks_vm_size" {
  type        = string
  description = "AKS virtual machine size."
}

variable "acr_sku" {
  type        = string
  description = "Azure Container Registry SKU."
}

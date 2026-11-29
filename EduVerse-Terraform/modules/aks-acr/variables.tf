variable "resource_group_name" {
  type        = string
  description = "Name of the Azure resource group that will contain AKS and ACR."

  validation {
    condition     = length(var.resource_group_name) >= 1 && length(var.resource_group_name) <= 90 && can(regex("^[A-Za-z0-9._() -]+$", var.resource_group_name)) && !endswith(var.resource_group_name, ".")
    error_message = "resource_group_name must be 1-90 characters, use only Azure-supported resource group name characters, and not end with a period."
  }
}

variable "location" {
  type        = string
  description = "Azure region in which to deploy the AKS cluster and container registry."

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "location must not be empty."
  }
}

variable "aks_cluster_name" {
  type        = string
  description = "Name of the Azure Kubernetes Service cluster."

  validation {
    condition     = length(var.aks_cluster_name) >= 1 && length(var.aks_cluster_name) <= 63 && can(regex("^[a-z0-9]([-a-z0-9]*[a-z0-9])?$", var.aks_cluster_name))
    error_message = "aks_cluster_name must be 1-63 lowercase letters, numbers, or hyphens, and start and end with a letter or number."
  }
}

variable "aks_dns_prefix" {
  type        = string
  description = "DNS prefix used to create the AKS cluster's API server endpoint."

  validation {
    condition     = length(var.aks_dns_prefix) >= 1 && length(var.aks_dns_prefix) <= 54 && can(regex("^[a-z0-9]([-a-z0-9]*[a-z0-9])?$", var.aks_dns_prefix))
    error_message = "aks_dns_prefix must be 1-54 lowercase letters, numbers, or hyphens, and start and end with a letter or number."
  }
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version in major.minor or major.minor.patch format."

  validation {
    condition     = can(regex("^[0-9]+[.][0-9]+([.][0-9]+)?$", var.kubernetes_version))
    error_message = "kubernetes_version must use major.minor or major.minor.patch format, such as 1.36 or 1.36.5."
  }
}

variable "aks_node_count" {
  type        = number
  description = "Number of Linux nodes in the AKS default node pool."

  validation {
    condition     = var.aks_node_count >= 1 && floor(var.aks_node_count) == var.aks_node_count
    error_message = "aks_node_count must be a whole number greater than or equal to 1."
  }
}

variable "aks_vm_size" {
  type        = string
  description = "Azure virtual machine size for each node in the AKS default node pool."

  validation {
    condition     = length(trimspace(var.aks_vm_size)) > 0
    error_message = "aks_vm_size must not be empty."
  }
}


variable "acr_name" {
  type        = string
  description = "Globally unique name of the Azure Container Registry."

  validation {
    condition     = length(var.acr_name) >= 5 && length(var.acr_name) <= 50 && can(regex("^[a-z0-9]+$", var.acr_name))
    error_message = "acr_name must be 5-50 lowercase alphanumeric characters."
  }
}

variable "acr_sku" {
  type        = string
  description = "Pricing tier for the Azure Container Registry."

  validation {
    condition     = contains(["Basic", "Standard", "Premium"], var.acr_sku)
    error_message = "acr_sku must be Basic, Standard, or Premium."
  }
}

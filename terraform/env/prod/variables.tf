variable "location" {
  description = "Azure region"
}

variable "resource_group_name" {
  description = "Resource group name"
}

variable "cluster_name" {
  description = "AKS cluster name"
}

variable "node_count" {
  description = "Number of AKS nodes"
  type        = number
}

variable "vm_size" {
  description = "VM size for AKS nodes"
}

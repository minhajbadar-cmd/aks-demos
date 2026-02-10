terraform {
  required_version = "~>1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.100"
    }
  }
}
provider "azurerm" {
  features {}
  skip_provider_registration = true
}

module "aks" {
  source = "../../modules/aks"

  location            = var.location
  resource_group_name = var.resource_group_name
  cluster_name        = var.cluster_name
  node_count          = var.node_count
  vm_size             = var.vm_size
}

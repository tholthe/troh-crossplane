terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.46.0, < 5.0.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">= 2.12.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.27.0"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  kube_connection = length(data.azurerm_kubernetes_cluster.this.kube_admin_config) > 0 ? data.azurerm_kubernetes_cluster.this.kube_admin_config[0] : data.azurerm_kubernetes_cluster.this.kube_config[0]
}

# Cluster credentials are fetched at runtime via the azurerm data source below.
# Run `terraform apply` in AKS-AVM first, then run `terraform apply` here.
provider "helm" {
  kubernetes = {
    host                   = local.kube_connection.host
    client_certificate     = base64decode(local.kube_connection.client_certificate)
    client_key             = base64decode(local.kube_connection.client_key)
    cluster_ca_certificate = base64decode(local.kube_connection.cluster_ca_certificate)
  }
}

provider "kubernetes" {
  host                   = local.kube_connection.host
  client_certificate     = base64decode(local.kube_connection.client_certificate)
  client_key             = base64decode(local.kube_connection.client_key)
  cluster_ca_certificate = base64decode(local.kube_connection.cluster_ca_certificate)
}

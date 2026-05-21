# Look up the AKS cluster created by the AKS-AVM module
data "azurerm_kubernetes_cluster" "this" {
  name                = var.cluster_name
  resource_group_name = var.resource_group_name
}

resource "kubernetes_namespace_v1" "crossplane" {
  metadata {
    name = "crossplane-system"
  }
}

resource "helm_release" "crossplane" {
  name       = "crossplane"
  namespace  = kubernetes_namespace_v1.crossplane.metadata[0].name
  repository = "https://charts.crossplane.io/stable"
  chart      = "crossplane"
  version    = var.crossplane_version

  # Wait for all pods to be ready before Terraform considers this done
  wait    = true
  timeout = 300

  depends_on = [kubernetes_namespace_v1.crossplane]
}

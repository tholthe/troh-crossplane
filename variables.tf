variable "resource_group_name" {
  type        = string
  description = "Resource group containing the AKS cluster (must match AKS-AVM)"
}

variable "cluster_name" {
  type        = string
  description = "Name of the AKS cluster (must match AKS-AVM)"
}

variable "crossplane_version" {
  type        = string
  description = "Crossplane Helm chart version. See https://charts.crossplane.io/stable"
  default     = "1.18.1"
}

output "crossplane_namespace" {
  value       = kubernetes_namespace_v1.crossplane.metadata[0].name
  description = "Namespace where Crossplane is installed"
}

output "crossplane_version" {
  value       = helm_release.crossplane.version
  description = "Installed Crossplane Helm chart version"
}

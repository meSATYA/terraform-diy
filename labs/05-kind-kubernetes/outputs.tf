output "namespace_name" {
  description = "Namespace containing the demo resources"
  value       = var.namespace_name
}

output "deployment_name" {
  description = "Deployment name"
  value       = var.app_name
}

output "service_name" {
  description = "ClusterIP service name"
  value       = var.app_name
}

output "port_forward_command" {
  description = "Command to access the Service from the local machine"
  value       = "kubectl --context ${var.kube_context} -n ${var.namespace_name} port-forward service/${var.app_name} 8080:${var.service_port}"
}

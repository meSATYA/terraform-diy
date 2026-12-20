variable "kubeconfig_path" {
  description = "Path to the kubeconfig written by kind"
  type        = string
  default     = "~/.kube/config"
}

variable "kube_context" {
  description = "kubectl context for the local kind cluster"
  type        = string
  default     = "kind-docker-desktop"
}

variable "namespace_name" {
  description = "Namespace for the demo resources"
  type        = string
  default     = "terraform-demo"
}

variable "app_name" {
  description = "Name used for the web deployment and service"
  type        = string
  default     = "web"
}

variable "container_image" {
  description = "Container image used by the deployment"
  type        = string
  default     = "nginx:stable-alpine"
}

variable "replicas" {
  description = "Number of web pod replicas"
  type        = number
  default     = 2
  validation {
    condition     = var.replicas >= 1 && var.replicas <= 5
    error_message = "replicas must be between 1 and 5 for this local demo."
  }
}

variable "container_port" {
  description = "Port exposed by the web container"
  type        = number
  default     = 80
}

variable "service_port" {
  description = "Port exposed by the Kubernetes Service"
  type        = number
  default     = 80
}

variable "welcome_message" {
  description = "HTML served by the NGINX pods from a ConfigMap volume"
  type        = string
  default     = "<h1>Hello from Terraform on kind</h1>"
}

variable "common_labels" {
  description = "Labels added to the namespace and application resources"
  type        = map(string)
  default = {
    managed-by = "terraform"
    course     = "terraform-aws"
  }
}

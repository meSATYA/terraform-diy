variable "aws_region" {
  type        = string
  description = "An enabled region with EKS service and sufficient quotas"
  default     = "us-east-1"
}
variable "project_name" {
  type    = string
  default = "tfclass"
}
variable "environment" {
  type    = string
  default = "eks"
}
variable "admin_cidr" {
  type        = string
  description = "Public IPv4 CIDR allowed to reach the Kubernetes API, preferably /32"
  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && var.admin_cidr != "203.0.113.10/32"
    error_message = "Replace the example with your real public IPv4 address in CIDR form, preferably /32."
  }
}
variable "node_instance_type" {
  type        = string
  description = "Account-approved worker instance type"
  default     = "t3.small"
}




variable "aws_region" {
  description = "AWS region for all resources"
  type        = string
  default     = "us-east-1"
}
variable "project_name" {
  type        = string
  description = "Short lowercase name used in resource names"
  default     = "tfclass"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,15}$", var.project_name))
    error_message = "Use 3–16 lowercase letters, digits, or hyphens, starting with a letter."
  }
}
variable "environment" {
  type        = string
  description = "Environment tag and name component"
  default     = "student"
}
variable "vpc_cidr" {
  type        = string
  description = "IPv4 range for the practice VPC"
  default     = "10.42.0.0/16"
}
variable "ssh_cidr" {
  type        = string
  description = "Your public IPv4 address in CIDR form, for example 203.0.113.10/32"
  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && var.ssh_cidr != "203.0.113.10/32"
    error_message = "Replace the example with your real public IPv4 address in CIDR form, preferably /32."
  }
}
variable "instance_type" {
  type        = string
  description = "Small x86 instance for the web demo; change only to a type allowed by the account"
  default     = "t3.micro"
}


variable "aws_region" {
  description = "AWS region for the example"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Short, unique project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "typed-vars"
}

variable "vpc_cidr" {
  description = "VPC IPv4 address range"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR ranges for the two public subnets"
  type        = list(string)
}

variable "availability_zone_indexes" {
  description = "Two numeric indexes into the available AZ list"
  type        = tuple([number, number])
}

variable "ssh_cidrs" {
  description = "Unique IPv4 CIDRs allowed to SSH; empty disables SSH ingress"
  type        = set(string)
  default     = []
}

variable "enable_http" {
  description = "Whether to allow HTTP traffic"
  type        = bool
}

variable "ssh_port" {
  description = "TCP port used by the SSH rule"
  type        = number
}

variable "instance_settings" {
  description = "EC2 type and root volume settings"
  type = object({
    instance_type         = string
    root_volume_size      = number
    root_volume_encrypted = bool
  })
}

variable "common_tags" {
  description = "Additional tags to apply to module resources"
  type        = map(string)
}

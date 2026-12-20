variable "project_name" {
  description = "Short name used in resource names"
  type        = string
}

variable "environment" {
  description = "Environment name used in resource names"
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "Exactly two public subnet CIDR blocks"
  type        = list(string)
  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "Provide exactly two public subnet CIDR blocks."
  }
}

variable "availability_zone_indexes" {
  description = "Indexes of the two available zones used by the subnets"
  type        = tuple([number, number])
  default     = [0, 1]
}

variable "ssh_cidrs" {
  description = "Set of IPv4 CIDRs allowed to use SSH; an empty set disables SSH ingress"
  type        = set(string)
  default     = []
  validation {
    condition     = alltrue([for cidr in var.ssh_cidrs : can(cidrnetmask(cidr))])
    error_message = "Every SSH CIDR must be a valid IPv4 CIDR block."
  }
}

variable "enable_http" {
  description = "Whether to allow public HTTP traffic to the demo instance"
  type        = bool
  default     = true
}

variable "ssh_port" {
  description = "TCP port used for SSH ingress"
  type        = number
  default     = 22
  validation {
    condition     = var.ssh_port >= 1 && var.ssh_port <= 65535
    error_message = "ssh_port must be between 1 and 65535."
  }
}

variable "instance_settings" {
  description = "EC2 instance type and root disk settings"
  type = object({
    instance_type         = string
    root_volume_size      = number
    root_volume_encrypted = bool
  })
}

variable "common_tags" {
  description = "Tags applied to the resources in this module"
  type        = map(string)
  default     = {}
}

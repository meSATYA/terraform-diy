variable "aws_region" {
  description = "AWS region for the module example"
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
  default     = "module-demo"
}

variable "vpc_cidr" {
  description = "CIDR block for the foundation VPC"
  type        = string
  default     = "10.43.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public subnets"
  type        = list(string)
  default     = ["10.43.1.0/24", "10.43.2.0/24"]
}

variable "availability_zone_indexes" {
  description = "Indexes for the two available zones"
  type        = tuple([number, number])
  default     = [0, 1]
}

variable "ssh_cidrs" {
  description = "Set of CIDRs allowed to SSH; leave empty to disable SSH ingress"
  type        = set(string)
  default     = []
}

variable "enable_http" {
  description = "Whether the security group allows public HTTP traffic"
  type        = bool
  default     = true
}

variable "ssh_port" {
  description = "SSH TCP port"
  type        = number
  default     = 22
}

variable "instance_settings" {
  description = "EC2 instance type and root volume settings"
  type = object({
    instance_type         = string
    root_volume_size      = number
    root_volume_encrypted = bool
  })
  default = {
    instance_type         = "t3.micro"
    root_volume_size      = 8
    root_volume_encrypted = true
  }
}

variable "common_tags" {
  description = "Additional tags applied to resources created by the module"
  type        = map(string)
  default     = {}
}

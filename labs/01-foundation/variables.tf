variable "aws_region" {
  description = "AWS region for this lab sequence"
  type        = string
  default     = "us-east-1"
}
variable "project_name" {
  type        = string
  description = "Short name used in resource tags and names"
  default     = "tfclass"
}
variable "environment" {
  type        = string
  description = "Environment tag"
  default     = "student"
}
variable "vpc_cidr" {
  type        = string
  description = "IPv4 range for the practice VPC"
  default     = "10.42.0.0/16"
}
variable "instance_type" {
  type        = string
  description = "Account-approved small instance type"
  default     = "t3.micro"
}
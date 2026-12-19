variable "aws_region" {
  description = "Enabled region with EKS and sufficient quotas"
  type        = string
  default     = "us-east-1"
}
variable "project_name" {
  type        = string
  description = "Short lowercase name; keep unique for your account"
  default     = "tfclass"
}
variable "environment" {
  type        = string
  description = "Environment tag"
  default     = "eks"
}
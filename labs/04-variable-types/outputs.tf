output "vpc_id" {
  value       = module.foundation.vpc_id
  description = "VPC ID returned by the child module"
}

output "instance_id" {
  value       = module.foundation.instance_id
  description = "EC2 instance ID returned by the child module"
}

output "website_url" {
  value       = module.foundation.website_url
  description = "HTTP URL returned by the child module"
}

output "s3_bucket_name" {
  value       = module.foundation.s3_bucket_name
  description = "S3 bucket name returned by the child module"
}

output "ecr_repository_url" {
  value       = module.foundation.ecr_repository_url
  description = "ECR URL returned by the child module"
}

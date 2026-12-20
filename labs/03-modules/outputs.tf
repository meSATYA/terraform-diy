output "vpc_id" {
  description = "VPC created by the foundation module"
  value       = module.foundation.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of both public subnets"
  value       = [module.foundation.public_subnet_a_id, module.foundation.public_subnet_b_id]
}

output "instance_id" {
  description = "ID of the demo EC2 instance"
  value       = module.foundation.instance_id
}

output "website_url" {
  description = "HTTP URL for the demo web page"
  value       = module.foundation.website_url
}

output "s3_bucket_name" {
  description = "Name of the protected S3 bucket"
  value       = module.foundation.s3_bucket_name
}

output "ecr_repository_url" {
  description = "URL of the ECR repository"
  value       = module.foundation.ecr_repository_url
}

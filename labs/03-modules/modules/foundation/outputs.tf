output "vpc_id" {
  description = "ID of the foundation VPC"
  value       = aws_vpc.training.id
}

output "available_az_names" {
  description = "Available Availability Zone names in the configured region"
  value       = data.aws_availability_zones.available.names
}

output "public_subnet_a_id" {
  description = "ID of public subnet A"
  value       = aws_subnet.public_a.id
}

output "public_subnet_b_id" {
  description = "ID of public subnet B"
  value       = aws_subnet.public_b.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.training.id
}

output "security_group_id" {
  description = "ID of the web security group"
  value       = aws_security_group.web.id
}

output "ec2_role_name" {
  description = "Name of the EC2 IAM role"
  value       = aws_iam_role.ec2.name
}

output "instance_profile_name" {
  description = "Name of the EC2 instance profile"
  value       = aws_iam_instance_profile.ec2.name
}

output "amazon_linux_ami_id" {
  description = "ID of the selected Amazon Linux AMI"
  value       = data.aws_ami.amazon_linux.id
}

output "amazon_linux_ami_name" {
  description = "Name of the selected Amazon Linux AMI"
  value       = data.aws_ami.amazon_linux.name
}

output "instance_id" {
  description = "ID of the demo EC2 instance"
  value       = aws_instance.demo.id
}

output "instance_public_ip" {
  description = "Public IP address of the demo EC2 instance"
  value       = aws_instance.demo.public_ip
}

output "website_url" {
  description = "HTTP URL for the demo web page"
  value       = "http://${aws_instance.demo.public_ip}"
}

output "unique_suffix" {
  description = "Random suffix used in globally unique resource names"
  value       = random_id.suffix.hex
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.artifacts.id
}

output "ecr_repository_url" {
  description = "URL of the ECR repository"
  value       = aws_ecr_repository.app.repository_url
}

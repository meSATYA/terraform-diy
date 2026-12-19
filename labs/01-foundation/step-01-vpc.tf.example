resource "aws_vpc" "training" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = { Name = "${var.project_name}-${var.environment}-vpc" }
}
output "vpc_id" { value = aws_vpc.training.id }
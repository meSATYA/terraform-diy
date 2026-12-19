resource "aws_vpc" "eks" {
  cidr_block           = "10.52.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = { Name = "${local.cluster_name}-vpc" }
}
output "vpc_id" { value = aws_vpc.eks.id }
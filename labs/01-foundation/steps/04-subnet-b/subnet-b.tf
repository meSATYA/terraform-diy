resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.training.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, 2)
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true
  tags = { Name = "${var.project_name}-${var.environment}-public-b" }
}
output "public_subnet_b_id" { value = aws_subnet.public_b.id }
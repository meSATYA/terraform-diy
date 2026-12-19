resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.training.id
  cidr_block              = cidrsubnet(var.vpc_cidr, 8, 1)
  availability_zone       = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true
  tags = { Name = "${var.project_name}-${var.environment}-public-a" }
}
output "public_subnet_a_id" { value = aws_subnet.public_a.id }
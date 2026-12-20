resource "aws_subnet" "public_a" {
  vpc_id                  = aws_vpc.training.id
  cidr_block              = var.public_subnet_cidrs[0]
  availability_zone       = data.aws_availability_zones.available.names[var.availability_zone_indexes[0]]
  map_public_ip_on_launch = true
  tags = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-public-a" })
}

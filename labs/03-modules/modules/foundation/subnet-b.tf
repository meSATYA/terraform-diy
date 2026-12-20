resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.training.id
  cidr_block              = var.public_subnet_cidrs[1]
  availability_zone       = data.aws_availability_zones.available.names[var.availability_zone_indexes[1]]
  map_public_ip_on_launch = true
  tags = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-public-b" })
}

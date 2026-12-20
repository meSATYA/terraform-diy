resource "aws_route_table" "public" {
  vpc_id = aws_vpc.training.id
  tags   = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-public-rt" })
}

resource "aws_internet_gateway" "training" {
  vpc_id = aws_vpc.training.id
  tags   = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-igw" })
}

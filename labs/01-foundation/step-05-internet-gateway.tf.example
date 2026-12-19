resource "aws_internet_gateway" "training" {
  vpc_id = aws_vpc.training.id
  tags   = { Name = "${var.project_name}-${var.environment}-igw" }
}
output "internet_gateway_id" { value = aws_internet_gateway.training.id }
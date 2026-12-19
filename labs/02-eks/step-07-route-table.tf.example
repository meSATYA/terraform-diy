resource "aws_route_table" "public" {
  vpc_id = aws_vpc.eks.id
  tags   = { Name = "${local.cluster_name}-public-rt" }
}
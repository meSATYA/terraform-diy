resource "aws_subnet" "public_b" {
  vpc_id                  = aws_vpc.eks.id
  cidr_block              = "10.52.2.0/24"
  availability_zone       = data.aws_availability_zones.available.names[1]
  map_public_ip_on_launch = true
  tags = {
    Name                                   = "${local.cluster_name}-public-b"
    "kubernetes.io/role/elb"              = "1"
    "kubernetes.io/cluster/${local.cluster_name}" = "shared"
  }
}
resource "aws_security_group" "web" {
  name_prefix = "${var.project_name}-${var.environment}-"
  description = "HTTP access with optional SSH access from supplied CIDRs"
  vpc_id      = aws_vpc.training.id

  dynamic "ingress" {
    for_each = var.enable_http ? [true] : []
    content {
      description = "HTTP"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  dynamic "ingress" {
    for_each = var.ssh_cidrs
    content {
      description = "SSH from an allowed CIDR"
      from_port   = var.ssh_port
      to_port     = var.ssh_port
      protocol    = "tcp"
      cidr_blocks = [ingress.value]
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.common_tags, {
    Name = "${var.project_name}-${var.environment}-web-sg"
  })
}


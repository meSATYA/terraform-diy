variable "ssh_cidr" {
  description = "Your public IPv4 address in CIDR form, preferably /32"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && var.ssh_cidr != "203.0.113.10/32"
    error_message = "Replace the example value with your real public IPv4 CIDR."
  }
}
resource "aws_security_group" "web" {
  name_prefix = "${var.project_name}-${var.environment}-"
  description = "Class demo; SSH limited to the supplied address"
  vpc_id      = aws_vpc.training.id
  ingress {
    description = "HTTP demo"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "SSH from student CIDR"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = { Name = "${var.project_name}-${var.environment}-web-sg" }
}
output "security_group_id" { value = aws_security_group.web.id }
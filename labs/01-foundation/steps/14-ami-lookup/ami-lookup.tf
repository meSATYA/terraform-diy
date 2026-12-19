data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
output "amazon_linux_ami_id" { value = data.aws_ami.amazon_linux.id }
output "amazon_linux_ami_name" { value = data.aws_ami.amazon_linux.name }
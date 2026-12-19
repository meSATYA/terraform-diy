resource "aws_instance" "demo" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.public_a.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2.name
  associate_public_ip_address = true
  user_data_replace_on_change = true
  user_data = <<-EOF
    #!/bin/bash
    set -euxo pipefail
    dnf update -y
    dnf install -y httpd
    systemctl enable --now httpd
    echo '<h1>EC2 created by Terraform</h1>' > /var/www/html/index.html
  EOF
  metadata_options {
    http_tokens = "required"
  }
  root_block_device {
    encrypted   = true
    volume_type = "gp3"
  }
  tags = { Name = "${var.project_name}-${var.environment}-web" }
}
output "instance_id" { value = aws_instance.demo.id }
output "instance_public_ip" { value = aws_instance.demo.public_ip }
output "website_url" { value = "http://${aws_instance.demo.public_ip}" }


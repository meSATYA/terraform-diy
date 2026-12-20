resource "aws_instance" "demo" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_settings.instance_type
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
    encrypted   = var.instance_settings.root_volume_encrypted
    volume_type = "gp3"
    volume_size = var.instance_settings.root_volume_size
  }
  tags = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-web" })
}


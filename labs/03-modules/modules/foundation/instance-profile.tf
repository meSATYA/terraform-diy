resource "aws_iam_instance_profile" "ec2" {
  name = "${var.project_name}-${var.environment}-profile"
  role = aws_iam_role.ec2.name
  depends_on = [aws_iam_role_policy_attachment.ec2_ssm]
  tags = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-profile" })
}


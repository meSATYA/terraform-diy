resource "aws_iam_instance_profile" "ec2" {
  name = "${var.project_name}-${var.environment}-profile"
  role = aws_iam_role.ec2.name
  depends_on = [aws_iam_role_policy_attachment.ec2_ssm]
}
output "instance_profile_name" { value = aws_iam_instance_profile.ec2.name }


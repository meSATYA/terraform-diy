variable "admin_cidr" {
  description = "Your public IPv4 address in CIDR form, preferably /32"
  type        = string
  validation {
    condition     = can(cidrnetmask(var.admin_cidr)) && var.admin_cidr != "203.0.113.10/32"
    error_message = "Replace the example value with your real public IPv4 CIDR."
  }
}
resource "aws_eks_cluster" "training" {
  name     = local.cluster_name
  role_arn = aws_iam_role.cluster.arn
  access_config {
    authentication_mode                         = "API_AND_CONFIG_MAP"
    bootstrap_cluster_creator_admin_permissions = true
  }
  vpc_config {
    subnet_ids              = [aws_subnet.public_a.id, aws_subnet.public_b.id]
    endpoint_public_access  = true
    endpoint_private_access = true
    public_access_cidrs     = [var.admin_cidr]
  }
  depends_on = [aws_iam_role_policy_attachment.cluster_policy]
}
output "cluster_endpoint" { value = aws_eks_cluster.training.endpoint }
output "cluster_arn" { value = aws_eks_cluster.training.arn }
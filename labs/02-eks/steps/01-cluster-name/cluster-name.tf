resource "random_id" "cluster_suffix" {
  byte_length = 3
}
locals {
  cluster_name = "${var.project_name}-${var.environment}-${random_id.cluster_suffix.hex}"
}
output "cluster_name" { value = local.cluster_name }
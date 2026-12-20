resource "aws_s3_bucket" "artifacts" {
  bucket        = "${var.project_name}-${var.environment}-${random_id.suffix.hex}"
  force_destroy = false
  tags          = merge(var.common_tags, { Name = "${var.project_name}-${var.environment}-artifacts" })
}

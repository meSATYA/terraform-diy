resource "aws_s3_bucket" "artifacts" {
  bucket        = "${var.project_name}-${var.environment}-${random_id.suffix.hex}"
  force_destroy = false
  tags          = { Name = "${var.project_name}-${var.environment}-artifacts" }
}
output "s3_bucket_name" { value = aws_s3_bucket.artifacts.id }
resource "aws_ecr_repository" "app" {
  name                 = "${var.project_name}/${var.environment}/demo-${random_id.suffix.hex}"
  force_delete         = true
  image_tag_mutability = "IMMUTABLE"
  image_scanning_configuration {
    scan_on_push = true
  }
  encryption_configuration {
    encryption_type = "AES256"
  }
  tags = { Name = "${var.project_name}-${var.environment}-ecr" }
}
output "ecr_repository_url" { value = aws_ecr_repository.app.repository_url }
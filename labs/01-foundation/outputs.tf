output "vpc_id" { value = aws_vpc.training.id }
output "public_subnet_ids" { value = { for name, subnet in aws_subnet.public : name => subnet.id } }
output "instance_id" { value = aws_instance.demo.id }
output "instance_public_ip" { value = aws_instance.demo.public_ip }
output "website_url" { value = "http://${aws_instance.demo.public_ip}" }
output "s3_bucket_name" { value = aws_s3_bucket.artifacts.id }
output "ecr_repository_url" { value = aws_ecr_repository.app.repository_url }
output "ec2_role_name" { value = aws_iam_role.ec2.name }

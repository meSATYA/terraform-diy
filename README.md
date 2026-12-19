# Learn Terraform with AWS

Use the [course guide](course/README.md) to get started and follow the labs in order. The labs use plain Terraform configuration files. Run `terraform init` once in each workspace, then use `terraform plan` and `terraform apply` after each incremental resource. On an Ubuntu EC2 instance, attach an IAM instance profile so the AWS provider can get credentials without access keys.

Start with [Lab 00](labs/00-basics/README.md) to practice Terraform without creating cloud resources. Then follow [Lab 01](labs/01-foundation/README.md) to build a VPC, subnets, routes, IAM, EC2, S3, and ECR one component at a time. Continue with [Lab 02](labs/02-application/README.md) for advanced Terraform patterns. [Lab 03](labs/03-eks/README.md) is an optional EKS lab.

The 11-slide visual presentation is available in the presentation viewer as **Terraform on AWS: Foundations to EKS**. Export it from the viewer as a PowerPoint file when needed.









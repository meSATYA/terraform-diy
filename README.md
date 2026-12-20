# Learn Terraform with AWS

Use the [course guide](course/README.md) to get started and follow the labs in order. The labs use plain Terraform configuration files. Run `terraform init` once in each lab folder, then use `terraform plan` and `terraform apply` after each incremental resource. On an Ubuntu EC2 instance, attach an IAM instance profile so the AWS provider can get credentials without access keys.

Start with [Lab 00](labs/00-basics/README.md) to practice Terraform without creating cloud resources. Then follow [Lab 01](labs/01-foundation/README.md) to build a VPC, subnets, routes, IAM, EC2, S3, and ECR one component at a time. [Lab 02](labs/02-eks/README.md) is an optional EKS lab. [Lab 03](labs/03-modules/README.md) packages the foundation resources as a reusable module, and [Lab 04](labs/04-variable-types/README.md) passes typed variables through that module. [Lab 05](labs/05-kind-kubernetes/README.md) manages Kubernetes resources on a local kind cluster.

The 11-slide visual presentation is available in the presentation viewer as **Terraform on AWS: Foundations to EKS**. Export it from the viewer as a PowerPoint file when needed.









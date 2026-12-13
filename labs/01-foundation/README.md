# Lab 01 — AWS foundation

## Concepts

Provider and version constraints, lock file, variables, validation, locals, data sources, resource references, `for_each`, implicit dependencies, outputs, default tags, IAM trust, security groups, routes, S3 security, and plan review.

## Before init

From this folder in Bash, export `AWS_REGION`. EC2 instance-role credentials work automatically; set `AWS_PROFILE` only if you intentionally use a named profile. Copy `terraform.tfvars.example` to `terraform.tfvars`, ensure `aws_region` matches `$AWS_REGION`, replace `ssh_cidr` with your public IPv4 `/32`, and choose a project name unique to your cohort. Then run `bash ../../scripts/preflight.sh` (optionally pass the expected account ID as the first argument). Keep `.tfvars` out of Git if it contains private values. Check `aws sts get-caller-identity` and two available AZs.

## Run

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
terraform output
```

Expected resources: one VPC, two public subnets in available AZs, an Internet Gateway, public route table and associations, a web security group, one small EC2 instance, an EC2 IAM role/profile, a random-suffixed encrypted/versioned private S3 bucket, and an ECR repository. There are no NAT gateways. The instance can reach the internet through the IGW; the SSH ingress is limited to the supplied CIDR. For class, HTTP is open to the internet to make the web response visible; destroy promptly.

Use `terraform state list`, `terraform state show aws_vpc.training`, and the AWS console to connect resource addresses to cloud objects. Change one tag and run plan again. Remove the resource block only in a disposable copy and inspect destroy actions. Do not run `terraform destroy` until students can identify the target resources and account.

## Cleanup

ECR is a disposable classroom repository and Terraform deletes its images when the repository is destroyed. S3 object versions must be removed before bucket teardown. Then run:

```bash
terraform destroy
```

Use the actual repository name from `terraform output` if project/environment differs. Confirm the plan lists only lab resources before typing `yes`. S3 has `force_destroy = false`; remove objects/versions from the console or CLI before destroying if students uploaded any. In the base exercise the bucket is empty, so Terraform can remove it.











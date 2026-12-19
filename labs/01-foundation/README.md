# Lab 01 — AWS foundation, one resource at a time

Build a small AWS environment incrementally. All Terraform files for this lab live in this folder. The resource files end in `.tf.example`, so Terraform ignores them until you activate a step by copying its file to `.tf`. Run Terraform commands from this folder.

## Start the lab

From the repository root:

```bash
cd labs/01-foundation
cp terraform.tfvars.example terraform.tfvars
```

Set a unique lowercase `project_name` in `terraform.tfvars`. The AWS provider reads the region from that file. Use an EC2 instance role for AWS credentials; do not put access keys in Terraform files.

Initialize the provider once:

```bash
terraform init
```

## Add resources in order

For each step, open its guide, copy the `.tf.example` file to the `.tf` filename shown there, then run `terraform plan` and `terraform apply` from this folder. Keep the active `.tf` files in place as you continue. Terraform will then plan the accumulated configuration.

| Step | Component | Requires |
|---|---|---|
| 01 | [VPC](step-01-vpc.md) | Lab files |
| 02 | [Available AZ data source](step-02-availability-zones.md) | VPC |
| 03 | [Public subnet A](step-03-subnet-a.md) | VPC, AZ lookup |
| 04 | [Public subnet B](step-04-subnet-b.md) | VPC, AZ lookup |
| 05 | [Internet Gateway](step-05-internet-gateway.md) | VPC |
| 06 | [Public route table](step-06-route-table.md) | VPC |
| 07 | [Default route](step-07-default-route.md) | Gateway, route table |
| 08 | [Subnet A association](step-08-associate-subnet-a.md) | Subnet A, route table |
| 09 | [Subnet B association](step-09-associate-subnet-b.md) | Subnet B, route table |
| 10 | [Security group](step-10-security-group.md) | VPC; set `ssh_cidr` first |
| 11 | [EC2 IAM role](step-11-iam-role.md) | None |
| 12 | [SSM policy attachment](step-12-ssm-policy.md) | IAM role |
| 13 | [Instance profile](step-13-instance-profile.md) | IAM role and policy attachment |
| 14 | [Amazon Linux AMI lookup](step-14-ami-lookup.md) | Lab files |
| 15 | [EC2 instance](step-15-ec2-instance.md) | Subnet A, security group, profile, AMI lookup |
| 16 | [Random suffix](step-16-random-suffix.md) | Random provider |
| 17 | [S3 bucket](step-17-s3-bucket.md) | Random suffix |
| 18 | [S3 versioning](step-18-s3-versioning.md) | S3 bucket |
| 19 | [S3 encryption](step-19-s3-encryption.md) | S3 bucket |
| 20 | [S3 public-access block](step-20-s3-public-access.md) | S3 bucket |
| 21 | [ECR repository](step-21-ecr-repository.md) | Random suffix |

Each time you add a component file, review the plan before applying. If Terraform reports an error, resolve it before activating the next step.

## Clean up

The S3 bucket has versioning enabled. If you uploaded objects, remove all object versions before destroying the bucket. From this folder, run `terraform destroy` and review the proposed deletions. Keep the state until destruction completes.

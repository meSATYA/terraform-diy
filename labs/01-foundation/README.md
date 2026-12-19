# Lab 01 — AWS resources, one step at a time

Build the foundation one resource at a time. Each numbered step adds one Terraform component file to the **same workspace and state**. Run Terraform from `student-workspace`, not from the `steps/` directories. Add files in order, and run a plan before each apply.

## Start the persistent workspace

From the repository root:

```bash
cp -a labs/01-foundation/starter labs/01-foundation/student-workspace
cd labs/01-foundation/student-workspace
cp terraform.tfvars.example terraform.tfvars
terraform init
```

Set a unique lowercase `project_name` before applying; IAM role and instance-profile names use this value. Use the EC2 instance role for AWS credentials. The AWS provider reads the region from `terraform.tfvars`. Keep running Terraform commands from `student-workspace`; its `.terraform/` directory, lock file, and state preserve the same Terraform root.

## Progressive steps

| Step | Add this component | Requires |
|---|---|---|
| 01 | [VPC](steps/01-vpc/README.md) | Starter only |
| 02 | [Available AZ data source](steps/02-availability-zones/README.md) | VPC |
| 03 | [Public subnet A](steps/03-subnet-a/README.md) | VPC, AZ lookup |
| 04 | [Public subnet B](steps/04-subnet-b/README.md) | VPC, AZ lookup |
| 05 | [Internet Gateway](steps/05-internet-gateway/README.md) | VPC |
| 06 | [Public route table](steps/06-route-table/README.md) | VPC |
| 07 | [Default route](steps/07-default-route/README.md) | Gateway, route table |
| 08 | [Subnet A association](steps/08-associate-subnet-a/README.md) | Subnet A, route table |
| 09 | [Subnet B association](steps/09-associate-subnet-b/README.md) | Subnet B, route table |
| 10 | [Security group](steps/10-security-group/README.md) | VPC; set ssh_cidr first |
| 11 | [EC2 IAM role](steps/11-iam-role/README.md) | None |
| 12 | [SSM policy attachment](steps/12-ssm-policy/README.md) | IAM role |
| 13 | [Instance profile](steps/13-instance-profile/README.md) | IAM role and policy attachment |
| 14 | [Amazon Linux AMI lookup](steps/14-ami-lookup/README.md) | Starter only |
| 15 | [EC2 instance](steps/15-ec2-instance/README.md) | Subnet A, security group, profile, AMI lookup |
| 16 | [Random suffix](steps/16-random-suffix/README.md) | Starter random provider |
| 17 | [S3 bucket](steps/17-s3-bucket/README.md) | Random suffix |
| 18 | [S3 versioning](steps/18-s3-versioning/README.md) | S3 bucket |
| 19 | [S3 encryption](steps/19-s3-encryption/README.md) | S3 bucket |
| 20 | [S3 public-access block](steps/20-s3-public-access/README.md) | S3 bucket |
| 21 | [ECR repository](steps/21-ecr-repository/README.md) | Random suffix |

For each step, read its `README.md`, then copy its single `.tf` file into `student-workspace`. Example from the workspace directory:

```bash
cp ../steps/01-vpc/vpc.tf .
terraform plan
terraform apply
```

Review the plan before every apply. Continue with `../steps/02-availability-zones/availability-zones.tf`, then proceed in numeric order. If a plan fails, stop and resolve it before adding the next component.

## Cleanup

The final S3 bucket has versioning enabled and refuses force deletion. Remove every object version first if you uploaded anything. The ECR repository removes images on destroy. From the same workspace:

```bash
terraform destroy
```

Read the destroy plan, confirm it contains only this lab, and then remove the local workspace if desired. Do not delete the state before destroying the resources.


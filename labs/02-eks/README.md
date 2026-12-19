# Lab 03 — EKS, built in small increments

This is an optional, separate Terraform root and state. Each numbered step adds one `.tf` file to the same EKS workspace. Run these steps only after checking cost, quotas, EKS service availability, IAM `iam:PassRole`, and EC2 capacity. The control plane and worker nodes incur ongoing charges.

## Start the EKS workspace

From the repository root:

```bash
cp -a labs/03-eks/starter labs/03-eks/student-workspace
cd labs/03-eks/student-workspace
cp terraform.tfvars.example terraform.tfvars
terraform init
```

Keep this workspace separate from Lab 01. It has a separate state and independently managed VPC. Use the EC2 instance role for credentials. The AWS provider reads the region from `terraform.tfvars`.

## Incremental path

Read the README in each step and copy its single Terraform file into `student-workspace` in order. After each addition, run `terraform plan` and `terraform apply`.

| Step | Component |
|---|---|
| 01 | [Unique cluster name](steps/01-cluster-name/README.md) |
| 02 | [EKS VPC](steps/02-vpc/README.md) |
| 03 | [Available AZ lookup](steps/03-availability-zones/README.md) |
| 04 | [Public subnet A with EKS tags](steps/04-subnet-a/README.md) |
| 05 | [Public subnet B with EKS tags](steps/05-subnet-b/README.md) |
| 06 | [Internet Gateway](steps/06-internet-gateway/README.md) |
| 07 | [Public route table](steps/07-route-table/README.md) |
| 08 | [Default route](steps/08-default-route/README.md) |
| 09 | [Subnet A route association](steps/09-associate-subnet-a/README.md) |
| 10 | [Subnet B route association](steps/10-associate-subnet-b/README.md) |
| 11 | [Cluster IAM trust role](steps/11-cluster-iam-role/README.md) |
| 12 | [EKS cluster policy attachment](steps/12-cluster-policy/README.md) |
| 13 | [EKS cluster control plane](steps/13-eks-cluster/README.md) |
| 14 | [Worker IAM role](steps/14-node-iam-role/README.md) |
| 15 | [Worker-node policy attachment](steps/15-node-worker-policy/README.md) |
| 16 | [VPC CNI policy attachment](steps/16-node-cni-policy/README.md) |
| 17 | [ECR pull-only policy attachment](steps/17-node-ecr-policy/README.md) |
| 18 | [Managed node group](steps/18-node-group/README.md) |

## Cleanup

From the EKS workspace, inspect and apply `terraform destroy`. Wait for EKS and node-group deletion, then verify the EKS VPC, IAM roles, and EC2 instances are gone. Do not remove the state file before destroy.


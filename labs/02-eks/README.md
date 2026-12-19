# Lab 02 — EKS, one resource at a time

This optional lab creates a separate VPC, EKS cluster, and managed node group. EKS resources can take several minutes to create and incur ongoing charges. Account quotas, IAM permissions, service availability, and EC2 capacity can affect whether creation succeeds.

All Terraform files for this lab live in this folder. Resource files end in `.tf.example` until you activate a step by copying the file to `.tf`. Run Terraform commands from this folder. Keep this lab's state separate from Lab 01.

## Start the lab

From the repository root:

```bash
cd labs/02-eks
cp terraform.tfvars.example terraform.tfvars
```

Set a unique lowercase `project_name` and the AWS region in `terraform.tfvars`. Use an EC2 instance role with the permissions required by EKS, IAM, EC2, and VPC. Initialize the provider once:

```bash
terraform init
```

## Add resources in order

Open each step guide. Copy its `.tf.example` file to the `.tf` filename shown in the guide, then run `terraform plan` and `terraform apply` from this folder. Keep active `.tf` files in place as you continue so Terraform sees the full configuration.

| Step | Component |
|---|---|
| 01 | [Unique cluster name](step-01-cluster-name.md) |
| 02 | [EKS VPC](step-02-vpc.md) |
| 03 | [Available AZ lookup](step-03-availability-zones.md) |
| 04 | [Public subnet A with EKS tags](step-04-subnet-a.md) |
| 05 | [Public subnet B with EKS tags](step-05-subnet-b.md) |
| 06 | [Internet Gateway](step-06-internet-gateway.md) |
| 07 | [Public route table](step-07-route-table.md) |
| 08 | [Default route](step-08-default-route.md) |
| 09 | [Subnet A route association](step-09-associate-subnet-a.md) |
| 10 | [Subnet B route association](step-10-associate-subnet-b.md) |
| 11 | [Cluster IAM trust role](step-11-cluster-iam-role.md) |
| 12 | [EKS cluster policy attachment](step-12-cluster-policy.md) |
| 13 | [EKS cluster control plane](step-13-eks-cluster.md) |
| 14 | [Worker IAM role](step-14-node-iam-role.md) |
| 15 | [Worker-node policy attachment](step-15-node-worker-policy.md) |
| 16 | [VPC CNI policy attachment](step-16-node-cni-policy.md) |
| 17 | [ECR pull-only policy attachment](step-17-node-ecr-policy.md) |
| 18 | [Managed node group](step-18-node-group.md) |

## Clean up

From this folder, run `terraform destroy` and review the proposed deletions. Wait for the EKS cluster and node group to finish deleting, then verify the VPC, IAM roles, and EC2 instances are gone. Keep the state until destruction completes.

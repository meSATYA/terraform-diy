# Lab 03 — Amazon EKS

## Cost and time

Optional advanced lab. EKS control plane, EC2 nodes, public IPv4 addresses, and data transfer can incur charges. Cluster creation often takes several minutes. Confirm account quotas and enabled service access before class, set a cleanup time, and run destroy as soon as students finish. `terraform destroy` can also take several minutes.

## Architecture

Two public subnets in available AZs, an Internet Gateway and public routes, an EKS control plane with API endpoint access restricted to `admin_cidr`, a cluster IAM role, a managed node group, and a node IAM role with worker, CNI, and ECR pull policies. For a production cluster, prefer private worker subnets with controlled egress, endpoint restrictions, least privilege, add-on management, logging, encryption, and an organizational module.

## Preflight

Use the same EC2 role for all commands. From this folder, copy the tfvars example, ensure `aws_region` matches `$AWS_REGION`, replace `admin_cidr` with your public `/32`, then run `bash ../../scripts/preflight.sh` (optionally pass the expected account ID as the first argument). Verify enabled EKS in the region, `eks:CreateCluster`, `eks:CreateNodegroup`, `iam:PassRole`, IAM role/policy operations, EC2/VPC operations, two AZs, EC2 capacity, and service quotas. Install `kubectl` for the matching EKS Kubernetes version. Confirm that the current AWS provider and Terraform versions have been approved by your organization.

## Run

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
aws eks update-kubeconfig --name "$(terraform output -raw cluster_name)" --region "$AWS_REGION"
kubectl get nodes
```

Inspect the cluster role versus node role. Explain why the node group waits for policy attachments and why subnet tags matter to Kubernetes load balancers. The cluster creator is given bootstrap admin access for this teaching environment; production access should use deliberate EKS access entries and scoped roles.

## Cleanup

```bash
terraform destroy
```

Read the destroy plan. Verify the cluster and node group disappear, then check EC2, VPC, IAM, and EKS console views for leftovers. If creation stopped partway, run `terraform plan` first and destroy from the resulting known state. Don't remove the state file to make an error disappear.






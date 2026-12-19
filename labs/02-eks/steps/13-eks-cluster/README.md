# 13-eks-cluster — EKS Cluster

**Adds:** The endpoint is reachable only from the supplied CIDR. Cluster creation takes several minutes.

**Requires:** Steps 04–12; set admin_cidr in terraform.tfvars

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/13-eks-cluster/eks-cluster.tf .
terraform plan
terraform apply
```

Before planning, add your public address to `terraform.tfvars` as `admin_cidr = "YOUR_PUBLIC_IP/32"`. Validation rejects the example documentation address. EKS creation takes several minutes. Read the plan before applying. Continue to the next numbered step only after this step succeeds.

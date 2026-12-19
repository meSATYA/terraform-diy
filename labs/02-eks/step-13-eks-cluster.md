# 13-eks-cluster — EKS Cluster

**Adds:** The endpoint is reachable only from the supplied CIDR. Cluster creation takes several minutes.

**Requires:** Steps 04–12; set admin_cidr in terraform.tfvars

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-13-eks-cluster.tf.example step-13-eks-cluster.tf
terraform plan
terraform apply
```

Before planning, add your public address to `terraform.tfvars` as `admin_cidr = "YOUR_PUBLIC_IP/32"`. Validation rejects the example documentation address. EKS creation takes several minutes. Read the plan before applying. Continue to the next numbered step only after this step succeeds.

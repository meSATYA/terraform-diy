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

Set `admin_cidr` in `terraform.tfvars` to the public IPv4 address your connection uses to reach AWS, with `/32` at the end. Do not use the EC2 instance's private address (for example, `10.x.x.x`); EKS rejects private addresses for `publicAccessCidrs`. To check the instance's public egress IP, run `curl -4 https://checkip.amazonaws.com`, then set `admin_cidr = "THAT_IP/32"`. Keep the endpoint restricted to your address; do not use `0.0.0.0/0`.

After correcting the value, run `terraform plan`, review the changes, and run `terraform apply` again. Continue to the next numbered step only after this step succeeds.

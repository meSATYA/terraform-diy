# 10-security-group — Security Group

**Adds:** HTTP is allowed for this lab. SSH is restricted to your public IP in CIDR form.

**Requires:** Step 01; set ssh_cidr in terraform.tfvars

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-10-security-group.tf.example step-10-security-group.tf
terraform plan
terraform apply
```

Before planning, add your public address to `terraform.tfvars` as `ssh_cidr = "YOUR_PUBLIC_IP/32"`. Validation rejects the example documentation address. Read the plan before applying. Continue to the next numbered step only after this step succeeds.

# 10-security-group — Security Group

**Adds:** HTTP is allowed for this lab. SSH is restricted to your public IP in CIDR form.

**Requires:** Step 01; set ssh_cidr in terraform.tfvars

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/10-security-group/security-group.tf .
terraform plan
terraform apply
```

Before planning, add your public address to `terraform.tfvars` as `ssh_cidr = "YOUR_PUBLIC_IP/32"`. Validation rejects the example documentation address. Read the plan before applying. Continue to the next numbered step only after this step succeeds.

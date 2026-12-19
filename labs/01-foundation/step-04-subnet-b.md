# 04-subnet-b — Subnet B

**Adds:** A second subnet uses a distinct CIDR and AZ.

**Requires:** Steps 01–02

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-04-subnet-b.tf.example step-04-subnet-b.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
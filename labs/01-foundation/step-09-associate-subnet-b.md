# 09-associate-subnet-b — Associate Subnet B

**Adds:** Subnet B receives the same public route through its own association.

**Requires:** Steps 04 and 06

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-09-associate-subnet-b.tf.example step-09-associate-subnet-b.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
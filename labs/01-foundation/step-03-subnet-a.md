# 03-subnet-a — Subnet A

**Adds:** The subnet references the VPC and the first available AZ, creating implicit dependencies.

**Requires:** Steps 01–02

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-03-subnet-a.tf.example step-03-subnet-a.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
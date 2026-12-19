# 06-route-table — Route Table

**Adds:** A route table belongs to a VPC and has no internet path until a route is added.

**Requires:** Step 01

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-06-route-table.tf.example step-06-route-table.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
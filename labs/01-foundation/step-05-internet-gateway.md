# 05-internet-gateway — Internet Gateway

**Adds:** The gateway attaches to a VPC; a gateway alone does not create a route.

**Requires:** Step 01

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-05-internet-gateway.tf.example step-05-internet-gateway.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
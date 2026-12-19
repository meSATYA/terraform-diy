# 02-availability-zones — Availability Zones

**Adds:** A data source reads account and region facts that Terraform does not manage.

**Requires:** Step 01

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-02-availability-zones.tf.example step-02-availability-zones.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
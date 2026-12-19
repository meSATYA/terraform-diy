# 07-default-route — Default Route

**Adds:** The route references both the table and gateway, so Terraform infers the dependencies.

**Requires:** Steps 05–06

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-07-default-route.tf.example step-07-default-route.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
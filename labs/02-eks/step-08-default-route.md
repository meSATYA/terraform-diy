# 08-default-route — Default Route

**Adds:** The public route sends outbound traffic through the Internet Gateway.

**Requires:** Steps 06–07

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-08-default-route.tf.example step-08-default-route.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
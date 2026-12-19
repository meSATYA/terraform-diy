# 16-random-suffix — Random Suffix

**Adds:** A random ID helps avoid collisions in globally unique S3 names and ECR names.

**Requires:** Starter random provider

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-16-random-suffix.tf.example step-16-random-suffix.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
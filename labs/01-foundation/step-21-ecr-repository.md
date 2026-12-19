# 21-ecr-repository — Ecr Repository

**Adds:** The private ECR repository uses immutable tags, encryption, and scan-on-push.

**Requires:** Step 15

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-21-ecr-repository.tf.example step-21-ecr-repository.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
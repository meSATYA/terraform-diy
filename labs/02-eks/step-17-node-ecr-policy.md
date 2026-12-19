# 17-node-ecr-policy — Node Ecr Policy

**Adds:** The read-only ECR policy lets nodes pull container images.

**Requires:** Step 14

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-17-node-ecr-policy.tf.example step-17-node-ecr-policy.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
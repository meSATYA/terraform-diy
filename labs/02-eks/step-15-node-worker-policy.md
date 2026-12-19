# 15-node-worker-policy — Node Worker Policy

**Adds:** The AWS managed worker policy grants node registration and operation permissions.

**Requires:** Step 14

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-15-node-worker-policy.tf.example step-15-node-worker-policy.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
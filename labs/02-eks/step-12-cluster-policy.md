# 12-cluster-policy — Cluster Policy

**Adds:** The managed EKS cluster policy grants the service permissions it needs.

**Requires:** Step 11

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-12-cluster-policy.tf.example step-12-cluster-policy.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
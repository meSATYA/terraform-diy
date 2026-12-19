# 11-cluster-iam-role — Cluster Iam Role

**Adds:** The trust policy lets the EKS service assume the control-plane role.

**Requires:** Step 01

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-11-cluster-iam-role.tf.example step-11-cluster-iam-role.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
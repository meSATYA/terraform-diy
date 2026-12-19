# 14-node-iam-role — Node Iam Role

**Adds:** The EC2 trust policy lets worker instances assume a separate node role.

**Requires:** Step 01

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-14-node-iam-role.tf.example step-14-node-iam-role.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
# 13-instance-profile — Instance Profile

**Adds:** EC2 receives the IAM role through an instance profile.

**Requires:** Step 11

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-13-instance-profile.tf.example step-13-instance-profile.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
# 08-associate-subnet-a — Associate Subnet A

**Adds:** The association connects subnet A to the public route table.

**Requires:** Steps 03 and 06

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-08-associate-subnet-a.tf.example step-08-associate-subnet-a.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
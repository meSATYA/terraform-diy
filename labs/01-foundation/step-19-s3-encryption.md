# 19-s3-encryption — S3 Encryption

**Adds:** New objects use default SSE-S3 encryption.

**Requires:** Step 16

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-19-s3-encryption.tf.example step-19-s3-encryption.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
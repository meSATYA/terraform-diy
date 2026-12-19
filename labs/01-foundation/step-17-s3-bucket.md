# 17-s3-bucket — S3 Bucket

**Adds:** The bucket name includes the random suffix. Force deletion stays disabled.

**Requires:** Step 15

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-17-s3-bucket.tf.example step-17-s3-bucket.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
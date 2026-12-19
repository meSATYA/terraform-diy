# 18-s3-versioning — S3 Versioning

**Adds:** Versioning keeps prior object versions; remove versions before deleting a populated bucket.

**Requires:** Step 16

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-18-s3-versioning.tf.example step-18-s3-versioning.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
# 18-s3-versioning — S3 Versioning

**Adds:** Versioning keeps prior object versions; remove versions before deleting a populated bucket.

**Requires:** Step 16

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/18-s3-versioning/s3-versioning.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
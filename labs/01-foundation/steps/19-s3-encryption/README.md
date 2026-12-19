# 19-s3-encryption — S3 Encryption

**Adds:** New objects use default SSE-S3 encryption.

**Requires:** Step 16

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/19-s3-encryption/s3-encryption.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
# 17-s3-bucket — S3 Bucket

**Adds:** The bucket name includes the random suffix. Force deletion stays disabled.

**Requires:** Step 15

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/17-s3-bucket/s3-bucket.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
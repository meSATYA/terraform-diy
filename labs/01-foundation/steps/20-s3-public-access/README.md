# 20-s3-public-access — S3 Public Access

**Adds:** The four controls block public ACL and policy exposure.

**Requires:** Step 16

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/20-s3-public-access/s3-public-access.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
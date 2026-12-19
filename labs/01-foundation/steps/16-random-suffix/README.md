# 16-random-suffix — Random Suffix

**Adds:** A random ID helps avoid collisions in globally unique S3 names and ECR names.

**Requires:** Starter random provider

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/16-random-suffix/random-suffix.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
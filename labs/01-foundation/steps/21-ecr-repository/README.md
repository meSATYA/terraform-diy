# 21-ecr-repository — Ecr Repository

**Adds:** The private ECR repository uses immutable tags, encryption, and scan-on-push.

**Requires:** Step 15

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/21-ecr-repository/ecr-repository.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
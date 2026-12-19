# 17-node-ecr-policy — Node Ecr Policy

**Adds:** The read-only ECR policy lets nodes pull container images.

**Requires:** Step 14

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/17-node-ecr-policy/node-ecr-policy.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
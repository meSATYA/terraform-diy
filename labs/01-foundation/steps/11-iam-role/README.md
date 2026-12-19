# 11-iam-role — Iam Role

**Adds:** The trust policy lets EC2 assume the role. The role has no permissions yet.

**Requires:** None

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/11-iam-role/ec2-iam-role.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
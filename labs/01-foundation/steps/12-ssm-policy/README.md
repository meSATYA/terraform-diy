# 12-ssm-policy — Ssm Policy

**Adds:** This attachment grants Systems Manager permissions without embedding credentials.

**Requires:** Step 11

From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/12-ssm-policy/ec2-ssm-policy.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
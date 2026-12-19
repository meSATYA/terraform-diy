# 15-node-worker-policy — Node Worker Policy

**Adds:** The AWS managed worker policy grants node registration and operation permissions.

**Requires:** Step 14

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/15-node-worker-policy/node-worker-policy.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
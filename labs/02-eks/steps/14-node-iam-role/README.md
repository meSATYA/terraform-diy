# 14-node-iam-role — Node Iam Role

**Adds:** The EC2 trust policy lets worker instances assume a separate node role.

**Requires:** Step 01

From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/14-node-iam-role/node-iam-role.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
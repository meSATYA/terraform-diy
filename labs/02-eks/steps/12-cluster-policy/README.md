# 12-cluster-policy — Cluster Policy

**Adds:** The managed EKS cluster policy grants the service permissions it needs.

**Requires:** Step 11

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/12-cluster-policy/cluster-policy.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
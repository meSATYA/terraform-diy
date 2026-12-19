# 11-cluster-iam-role — Cluster Iam Role

**Adds:** The trust policy lets the EKS service assume the control-plane role.

**Requires:** Step 01

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/11-cluster-iam-role/cluster-iam-role.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
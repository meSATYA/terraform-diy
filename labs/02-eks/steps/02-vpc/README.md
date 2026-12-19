# 02-vpc — Vpc

**Adds:** The VPC provides the network boundary for the control plane and managed node group.

**Requires:** Step 01

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/02-vpc/vpc.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
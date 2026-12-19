# 10-associate-subnet-b — Associate Subnet B

**Adds:** Subnet B receives the same public route through its own association.

**Requires:** Steps 05 and 07

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/10-associate-subnet-b/associate-subnet-b.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
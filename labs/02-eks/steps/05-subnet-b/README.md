# 05-subnet-b — Subnet B

**Adds:** A second tagged subnet puts the cluster across two available AZs.

**Requires:** Steps 01–03

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/05-subnet-b/subnet-b.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
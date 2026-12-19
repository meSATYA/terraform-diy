# 01-vpc — Vpc

**Adds:** A resource block manages one AWS VPC. The output exposes its ID.

**Requires:** Starter files only

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/01-vpc/vpc.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
# 06-route-table — Route Table

**Adds:** A route table belongs to a VPC and has no internet path until a route is added.

**Requires:** Step 01

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/06-route-table/route-table.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
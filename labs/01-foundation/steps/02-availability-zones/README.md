# 02-availability-zones — Availability Zones

**Adds:** A data source reads account and region facts that Terraform does not manage.

**Requires:** Step 01

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/02-availability-zones/availability-zones.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
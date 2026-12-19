# 03-availability-zones — Availability Zones

**Adds:** The data source finds AZs available to this account in the selected region.

**Requires:** Step 02

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/03-availability-zones/availability-zones.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
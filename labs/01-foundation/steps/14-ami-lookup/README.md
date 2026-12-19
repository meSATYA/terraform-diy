# 14-ami-lookup — Ami Lookup

**Adds:** The data source reads the latest Amazon Linux 2023 AMI for the configured region.

**Requires:** Starter files only

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/14-ami-lookup/ami-lookup.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
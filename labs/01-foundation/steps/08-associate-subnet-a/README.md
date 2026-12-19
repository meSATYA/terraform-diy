# 08-associate-subnet-a — Associate Subnet A

**Adds:** The association connects subnet A to the public route table.

**Requires:** Steps 03 and 06

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/08-associate-subnet-a/associate-subnet-a.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
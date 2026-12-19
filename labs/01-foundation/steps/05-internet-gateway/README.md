# 05-internet-gateway — Internet Gateway

**Adds:** The gateway attaches to a VPC; a gateway alone does not create a route.

**Requires:** Step 01

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/05-internet-gateway/internet-gateway.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
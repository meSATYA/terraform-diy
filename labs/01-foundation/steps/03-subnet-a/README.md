# 03-subnet-a — Subnet A

**Adds:** The subnet references the VPC and the first available AZ, creating implicit dependencies.

**Requires:** Steps 01–02

From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/03-subnet-a/subnet-a.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
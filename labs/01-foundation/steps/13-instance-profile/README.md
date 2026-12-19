# 13-instance-profile — Instance Profile

**Adds:** EC2 receives the IAM role through an instance profile.

**Requires:** Step 11

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/13-instance-profile/instance-profile.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
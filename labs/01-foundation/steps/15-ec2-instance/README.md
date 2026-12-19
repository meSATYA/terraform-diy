# 15-ec2-instance — EC2 Instance

**Adds:** The EC2 resource consumes the AMI lookup, subnet, security group, and instance profile from earlier steps.

**Requires:** Steps 03, 10, 13, and 14

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.



From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/15-ec2-instance/ec2-instance.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.


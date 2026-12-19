# 15-ec2-instance — EC2 Instance

**Adds:** The EC2 resource consumes the AMI lookup, subnet, security group, and instance profile from earlier steps.

**Requires:** Steps 03, 10, 13, and 14

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-15-ec2-instance.tf.example step-15-ec2-instance.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.


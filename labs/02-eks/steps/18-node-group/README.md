# 18-node-group — Node Group

**Adds:** The EKS managed node group creates one EC2 worker and can scale to two.

**Requires:** Steps 13–17

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/18-node-group/node-group.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
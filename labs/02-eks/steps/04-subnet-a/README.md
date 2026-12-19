# 04-subnet-a — Subnet A

**Adds:** The ELB and cluster tags let Kubernetes discover the subnet for load balancers.

**Requires:** Steps 01–03

**Important:** Do not run Terraform from the `steps/` folder. Copy this `.tf` file into the lab's `student-workspace` and run Terraform there. The workspace contains the provider and variable declarations this resource needs.


From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/04-subnet-a/subnet-a.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
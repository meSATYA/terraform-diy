# 04-subnet-a — Subnet A

**Adds:** The ELB and cluster tags let Kubernetes discover the subnet for load balancers.

**Requires:** Steps 01–03

From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/04-subnet-a/subnet-a.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
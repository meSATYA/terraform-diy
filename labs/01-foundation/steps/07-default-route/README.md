# 07-default-route — Default Route

**Adds:** The route references both the table and gateway, so Terraform infers the dependencies.

**Requires:** Steps 05–06

From your `student-workspace` directory, copy this component file:

```bash
cp ../steps/07-default-route/default-route.tf .
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
# Lab 00 — Terraform without cloud resources

This short opening lab uses Terraform's built-in `terraform_data` resource. It teaches the workflow without AWS credentials, cloud cost, or an external provider download.

```bash
terraform init
terraform plan
terraform apply
terraform destroy
```

Before applying, predict the resource address and output. Change `student_name` in the configuration and run `terraform plan` again. Observe how the changed input updates the managed object. Add a second `terraform_data` resource that references the first output, then inspect how the reference affects the dependency graph.

This lab uses no AWS services. Continue to [Lab 01](../01-foundation/README.md) when you can explain what init, plan, apply, state, and destroy do.


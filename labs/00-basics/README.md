# Lab 00 — Terraform without cloud resources

This short opening lab uses Terraform's built-in `terraform_data` resource. It teaches the workflow without AWS credentials, cloud cost, or an external provider download.

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
terraform output
terraform state list
terraform destroy
```

Before apply, ask students to predict the resource address and output. Change `student_name` in the configuration and plan again. Observe that a changed input updates the managed object. Add a second `terraform_data` resource that references the first output and identify the dependency in the graph.

The lab uses no AWS services. Continue to [Lab 01](../01-foundation/README.md) once students can explain init, plan, apply, state, and destroy.


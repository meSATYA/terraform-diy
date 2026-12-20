# Lab 03 — Reuse the foundation as a module

This lab packages the AWS resources from Lab 01 as a child module. The root configuration supplies inputs to `modules/foundation` and exposes selected module outputs.

```text
terraform.tfvars -> root variables -> module "foundation" -> AWS resources
                                   <- module outputs <-
```

## Files

- `main.tf` calls the module with `source = "./modules/foundation"`.
- `variables.tf` defines the inputs accepted by this root module.
- `modules/foundation/` contains the VPC, subnets, routes, security group, IAM role and instance profile, EC2 instance, S3 bucket protections, random suffix, and ECR repository.
- `modules/foundation/variables.tf` defines the child module's input contract; `modules/foundation/outputs.tf` defines the values the caller can use.
- `outputs.tf` returns selected module results to the root configuration.
- `terraform.tfvars.example` shows one set of input values.

## Run the example

From this folder:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Set a unique lowercase `project_name`. The sample leaves `ssh_cidrs` empty, so SSH ingress is disabled. Add your public IP in `/32` form only if you need SSH access. An EC2 instance profile must provide the AWS credentials and permissions.

```bash
terraform init
terraform plan
terraform apply
```

Review the plan before applying. The module creates the same foundation resource types as Lab 01, including an EC2 instance, S3 bucket, and ECR repository; these may incur AWS charges. To remove them, run `terraform destroy` from this folder. Delete any S3 object versions first.

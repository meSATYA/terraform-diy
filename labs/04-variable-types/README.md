# Lab 04 — Terraform variable types with a module

This lab passes typed root-module variables from `terraform.tfvars` into the reusable foundation module from [Lab 03](../03-modules/README.md). The same AWS resources are created by the child module; this lab focuses on how values are declared, supplied, converted, and passed through a module call.

## Types used here

| Type | Variable | Example value | Where it is used |
|---|---|---|---|
| `string` | `project_name`, `environment`, `vpc_cidr` | `"typed-vars"` | Resource names, tags, and network range |
| `bool` | `enable_http` | `true` | Adds or omits the HTTP ingress rule |
| `number` | `ssh_port`, `root_volume_size` | `22`, `8` | Security-group port and EC2 disk size |
| `list(string)` | `public_subnet_cidrs` | `[...]` | Ordered subnet CIDR values |
| `set(string)` | `ssh_cidrs` | `[]` | Unique SSH source CIDRs; order does not matter |
| `map(string)` | `common_tags` | `{ Course = "terraform" }` | Additional resource tags |
| `object({...})` | `instance_settings` | `{ instance_type = ..., ... }` | Related EC2 settings with named fields |
| `tuple([number, number])` | `availability_zone_indexes` | `[0, 1]` | Two AZ indexes with fixed positions |

Terraform converts the list written in `terraform.tfvars` to a set because `ssh_cidrs` is declared as `set(string)`. Duplicate CIDRs are removed and ordering is not significant for a set. A list keeps its order, while a tuple has a fixed length and type for each position.

## Run the lab

From this folder, create `terraform.tfvars` from the complete commented input example:

```bash
cp variable-examples.tfvars terraform.tfvars
```

Set a unique lowercase `project_name`. Keep `ssh_cidrs = []` to disable SSH ingress, or replace it with your public IPv4 CIDR in `/32` form. The AWS provider uses the EC2 instance role for credentials.

```bash
terraform init
terraform plan
terraform apply
```

In `main.tf`, trace each `var.*` value from the root configuration into `module "foundation"`. Then follow an output from `modules/foundation/outputs` back through this lab's `outputs.tf`. Change one value in `terraform.tfvars` at a time and use `terraform plan` to see its effect. To remove the resources, run `terraform destroy` from this folder. Empty the versioned S3 bucket first if you uploaded objects.

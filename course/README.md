# Terraform on AWS: From First Resource to EKS

Build Terraform skills from the first resource through practical AWS infrastructure. Complete the core networking, storage, IAM, EC2, and ECR labs without needing to complete the optional EKS lab.

## Course at a glance

- You need: basic terminal skills and familiarity with cloud concepts. No Terraform experience is required.
- Region used in examples: `us-east-1`; change it consistently if your account uses another region.
- Terraform 1.17.3 and AWS provider 6.75.0 are pinned in the lab files. Keep `.terraform.lock.hcl` with your configuration.
- Labs create billable AWS resources. EKS is optional; destroy its resources when you finish.

## Learning outcomes

By the end, you will be able to explain declarative infrastructure, HCL blocks and expressions, providers, resource references, variables, outputs, data sources, dependency graphs, state, plans, drift, modules, workspaces, lifecycle rules, `for_each`/`count`, sensitive values, remote state, IAM boundaries, and safe teardown. You will build and inspect an AWS VPC, subnets, routes, security group, EC2 instance, S3 bucket, IAM instance role, ECR repository, and optionally an EKS cluster with a managed node group.

## Safety and success criteria

The Terraform configuration does not contain AWS credentials. On EC2, attach an IAM instance profile with the permissions required by the resources you create; the AWS provider reads it automatically. Never put access keys in `.tf`, `.tfvars`, shell history, or source control. Use a sandbox account and a dedicated region. Set a budget alert before creating resources. Keep the EKS stage optional: its control plane and worker nodes incur ongoing charges, and account quotas or regional capacity can still block creation.

Before applying, confirm Terraform is installed, your EC2 instance has the required IAM instance profile, all required inputs are set, and the plan shows only the changes you expect. AWS permissions, quotas, service availability, and instance capacity depend on your account and region.

## Setup

1. Use an Ubuntu EC2 instance with Terraform installed and an attached IAM instance profile that grants the permissions required by the labs. The AWS provider uses the instance role automatically. Do not store long-lived access keys on the instance.
2. Start with [Lab 00](../labs/00-basics/README.md). For each AWS lab, copy `terraform.tfvars.example` to `terraform.tfvars` and set the region and project name for your environment.
3. From each lab folder, run `terraform init` once. Activate resource files in order, then run `terraform plan`, review the proposed changes, and run `terraform apply`.

## Labs

- [00 Basics](../labs/00-basics/README.md): Terraform workflow using the built-in `terraform_data` resource, with no AWS account or billable resources.
- [01 Foundation](../labs/01-foundation/README.md): 21 incremental steps, from VPC and subnets through EC2, IAM, S3, and ECR. Each step adds one component file to one persistent workspace and state.
- [02 EKS](../labs/02-eks/README.md): 18 incremental steps in a separate Terraform root, from cluster naming and VPC through IAM, control plane, and managed node group.
- [03 Modules](../labs/03-modules/README.md): package the Lab 01 foundation resources as a child module and call it from a root module.
- [04 Variable types](../labs/04-variable-types/README.md): pass strings, numbers, booleans, lists, sets, maps, objects, and tuples through `terraform.tfvars` and a module call.
- [05 Kubernetes on kind](../labs/05-kind-kubernetes/README.md): use Terraform's Kubernetes provider to manage a namespace, ConfigMap, Deployment, and Service on a local kind cluster.

## Learning path

| Step | Topics | You can… |
|---|---|---|
| 1 | Why IaC, Terraform workflow, HCL, providers, resources, references | Explain a plan and dependency graph |
| 2 | Variables, types, locals, outputs, data sources, expressions | Parameterize a reusable network |
| 3 | State, refresh, drift, locking, backend, sensitive data | Diagnose drift safely |
| 4 | Graph, implicit/explicit dependencies, lifecycle, provisioner tradeoffs | Predict replacement or in-place updates |
| 5 | Modules, composition, `for_each`, `count`, workspaces | Represent repeated subnets as a collection |
| 6 | AWS network, IAM, compute, S3, ECR | Apply and inspect the foundation resources |
| 7 | EKS resources, cluster access, managed nodes, cost and cleanup | Deploy, inspect, and destroy EKS resources |
| 8 | CI/CD, policy, import, moved blocks, troubleshooting, capstone | Review a change and explain its operational risk |

## Completion checklist

Before applying AWS resources, confirm your account, region, permissions, Terraform version, access to the provider registry, and budget alert. Review every plan before applying. When you finish a lab, run `terraform destroy` from its workspace and confirm the resources have been removed.


## Version and security references

- [Terraform releases](https://github.com/hashicorp/terraform/releases)
- [AWS provider releases](https://github.com/hashicorp/terraform-provider-aws/releases)
- [HashiCorp security bulletin HCSEC-2026-64](https://discuss.hashicorp.com/t/hcsec-2026-64-security-update-regarding-hashicorp-ci-systems-updated-december-9-2026/78844/1)







## Ubuntu install references

- [HashiCorp Terraform install guide](https://developer.hashicorp.com/terraform/install)





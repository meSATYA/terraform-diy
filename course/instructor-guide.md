# Instructor guide

## Teaching approach

Use a repeated loop: predict the change, inspect the HCL, run a read-only check, read the plan aloud, apply only after the plan matches the prediction, inspect AWS, then destroy or record the resource owner. Ask students what Terraform knows from configuration, state, and provider APIs at each step.

## Full curriculum (12–14 hours)

### 1. Infrastructure as code and Terraform's model (60 min)

- Imperative scripts versus desired state; repeatability and reviewable changes.
- Terraform Core, providers, provider plugins, configuration, state, and cloud APIs.
- HCL syntax: blocks, arguments, labels, expressions, comments, strings, collections, and types.
- Workflow: `init` installs providers and configures a backend; `validate` checks configuration; `plan` proposes a graph of actions; `apply` executes that plan; `destroy` removes managed objects.
- Distinguish provider configuration from resource configuration. Explain that init does not create AWS resources.

Prompt: ask students to predict why an EC2 resource can refer to a subnet declared later in the file. Show the implicit dependency graph.

### 2. Inputs, outputs, expressions, and data (75 min)

- Input variables, type constraints, defaults, descriptions, validation, and precedence (CLI `-var`, var files, environment, defaults).
- Locals for derived values; outputs as module interface; data sources for lookup of externally managed facts.
- Interpolation, `format`, `join`, `length`, `lookup`, `coalesce`, `try`, conditionals, and `for` expressions.
- `count` for indexed repetition; `for_each` for stable key-based resources. Explain why changing list order can churn `count` resources.
- Sensitive marking hides CLI display; it does not encrypt a value in state.

Exercise: set project and environment inputs, derive consistent names with locals, and output the VPC and subnet IDs.

### 3. Graph, lifecycle, and change safety (60 min)

- Implicit dependencies from references; `depends_on` only when behavior is not represented by a value reference.
- `create_before_destroy`, `prevent_destroy`, `ignore_changes`, and replacement indicators in plans.
- Provisioners as a last resort; prefer cloud-init, image builds, SSM, or configuration management.
- `terraform plan -out=tfplan` and `terraform apply tfplan` for applying a reviewed saved plan.
- Why broad `-auto-approve` use is a poor classroom habit.

### 4. State and collaboration (75 min)

- State maps configuration addresses to remote object identities and stores attributes. Treat it as sensitive.
- Local state is for a single-user experiment. Teams should use a secured remote backend with encryption, versioning, access controls, and locking. S3 backend locking behavior depends on Terraform version; use the current S3 lockfile option where supported and avoid assuming DynamoDB locking is required forever.
- State operations: `state list`, `state show`, `state mv`, `state rm`; `import` blocks and `terraform import`; `moved` blocks for refactors.
- Drift: refresh during plan; `-refresh-only` to reconcile state view; avoid manual state edits.
- Workspaces separate state instances, not credentials, accounts, or strong security boundaries.
- Never commit `.tfstate`, plan files, `.terraform/`, or credentials. Enable remote state encryption and least privilege.

### 5. Modules and reusable design (75 min)

- Root modules and child modules, input/output contracts, provider inheritance, version constraints, registry modules.
- Pin module/provider versions deliberately. Keep modules focused on one useful abstraction rather than wrapping every resource.
- `for_each` maps, `dynamic` blocks where they improve clarity, and module composition.
- Module testing options: `terraform validate`, plan-based checks, policy checks, and integration tests in isolated accounts.

### 6. Local workflow lab (30 min)

Start with [Lab 00](../labs/00-basics/README.md). Students run the entire Terraform lifecycle against the built-in `terraform_data` resource. This gives the class a working command sequence before AWS credentials or cloud resources enter the lesson.

### 7. AWS foundation lab (120 min)

Follow [01-foundation](../labs/01-foundation/README.md). Students copy one resource file at a time into a persistent workspace. They apply the VPC before subnets, then gateway, route table, routes, and associations. Later steps add the security group, IAM role and profile, a separate AMI lookup, EC2, S3 protections, and ECR. Treat the S3 and ECR steps as extensions if the live session runs short. Each plan shows only the new component and its dependencies. Show why the security group limits SSH to a caller-supplied CIDR and why instance credentials belong in an IAM role rather than a key on disk.

### 8. Application patterns (60 min)

Use the foundation configuration in a disposable copy for the advanced exercises. Refactor repeated values into locals and collections, change tags, inspect drift, import a pre-existing object in a sandbox, and practice a safe `moved` refactor. Discuss module boundaries, provider aliases, and account/region separation.

### 9. EKS lab (120–180 min, optional)

Follow [Lab 02 EKS](../labs/02-eks/README.md) in its own Terraform root. Add cluster naming, network resources, the control-plane role, cluster, node role and its individual policies, then the managed node group. Teach control plane versus worker nodes, subnet tags, endpoint reachability, and cleanup. EKS creation can take many minutes and may fail on quotas, permission boundaries, or capacity. In a live classroom, rehearse with the same account and role and have a fallback plan walkthrough ready.

### 10. Operations, CI, and capstone (90 min)

- `fmt`, `validate`, plan review, provider lock file, static analysis and policy-as-code.
- CI flow: format and validate on every change, plan with read-only credentials where possible, approve, apply with scoped credentials, archive plan securely.
- `terraform test` and external integration checks; do not mistake validation for cloud permission checks.
- Remote state and backend bootstrap sequencing.
- Capstone: propose a tagged, least-privilege web service network; peer review its plan; explain state handling, failure recovery, cost owner, and teardown.

## Live demo reliability runbook

### Before class (ideally 24 hours prior)

1. Use a dedicated sandbox account and student role, not a personal admin account. Confirm `sts:GetCallerIdentity` returns the expected account.
2. Select an enabled region and check two available AZs, EC2 instance availability, EKS service availability, EKS/VPC/EC2 quotas, and account SCPs / permission boundaries. AWS service quota and IAM policy details are account-specific.
3. Confirm network access to `registry.terraform.io` and AWS endpoints. Install the exact tested Terraform binary and retain `.terraform.lock.hcl` in each lab.
4. Run all commands with the same role students will use. Apply and destroy each stage in a clean sandbox. EKS gets its own rehearsal and teardown. At the time this module was prepared, HashiCorp advised pausing automated upgrades during its security investigation and reported verification of published Terraform provider release integrity; retain exact pins and recheck the bulletin before class.
5. Ensure account budget notification exists. Set a stop time for EKS and assign a cleanup owner.

### In class, before any apply

For AWS labs, run Terraform from the lab's root directory after copying `terraform.tfvars.example` to `terraform.tfvars`. Terraform uses the attached EC2 instance role for AWS credentials. Activate only the numbered `.tf.example` resource files needed for the current stage by copying each one to a `.tf` file in that same directory.

```bash
terraform init
terraform plan
terraform apply
```

Read the proposed changes in the plan before approving apply. If the plan shows an unexpected resource or replacement, stop and inspect the Terraform files and inputs.

### Common recovery

- `init` provider download error: check proxy/DNS/registry access; retain lock file; rerun `terraform init` after connectivity returns.
- Invalid credentials: check that the EC2 instance role is attached and has not been removed.
- `AccessDenied`: compare the action and resource ARN with the sandbox role; fix the role before retrying, never switch to personal admin credentials mid-demo.
- `InvalidParameter` / unsupported AZ: verify region and AZ mapping; use data source lookup rather than hard-coded AZ names.
- `InsufficientInstanceCapacity`: select an approved alternate instance type/AZ and re-plan. This cannot be solved by HCL validation.
- Name collision: foundation S3 name includes a random suffix; ECR repository is account/region scoped.
- EKS quota or access failure: stop and teach from plan / pre-created cluster; do not repeatedly apply. EKS stage can be skipped without blocking prior labs.
- Interrupted apply: rerun `terraform plan` to reconcile actual resources and state. Avoid manually deleting objects before a fresh plan.

## Teaching language for guarantees

Say: “These files are designed to pass local formatting and validation with the pinned toolchain. We rehearse them using the workshop role. AWS-side success still depends on the account, region, capacity, and service limits.” Do not promise a universal successful apply.















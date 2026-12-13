# Lab 02 — Refactoring and operations exercises

Use a disposable copy of Lab 01 and keep the same state directory for each exercise.

1. **Variables and validation:** change the instance size and SSH CIDR; intentionally give a malformed CIDR and observe validation before AWS calls.
2. **Locals:** move repeated name expressions into `locals`; plan should show no resource changes when names remain identical.
3. **`for_each`:** add a third subnet to the local map and predict the added route association. Explain stable keys.
4. **Data sources:** inspect the selected Amazon Linux AMI with `terraform console` and `terraform state show`.
5. **Lifecycle:** in a disposable branch, add `prevent_destroy = true` to a resource and see why a destroy plan is rejected. Remove the rule after discussion.
6. **Drift:** change a tag manually in the AWS console, run `terraform plan`, and inspect the corrective action. Never drift IAM or public access settings in a shared account.
7. **State:** compare `terraform state list` and `terraform show`; discuss why state can contain sensitive attributes even when variables/outputs are marked sensitive.
8. **Import and refactor:** use an instructor-created disposable bucket to practice an `import` block; use a `moved` block to rename a Terraform address without replacing the AWS resource.
9. **Backend and teamwork:** diagram an S3 backend with encryption, versioning, restricted IAM, and locking appropriate to the pinned Terraform version. Bootstrap backend resources separately from the state they will hold.
10. **Modules and workspaces:** extract one subnet or IAM role into a child module; compare workspace use with separate accounts and backend keys.
11. **Policy and delivery:** review a plan for public ingress, missing tags, unencrypted storage, broad IAM, and unexpected replacement. Show CI steps for fmt, validate, plan, approval, and apply.

Do not apply experimental lifecycle, import, or backend changes in the shared instructor state.

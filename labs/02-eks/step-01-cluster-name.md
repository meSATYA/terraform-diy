# 01-cluster-name — EKS Cluster Name

**Adds:** The random suffix makes the EKS cluster and Kubernetes subnet tags unique.

**Requires:** Starter files only

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-01-cluster-name.tf.example step-01-cluster-name.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.

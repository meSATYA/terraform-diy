# 16-node-cni-policy — Node Cni Policy

**Adds:** The CNI policy lets the network plugin manage pod networking.

**Requires:** Step 14

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-16-node-cni-policy.tf.example step-16-node-cni-policy.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
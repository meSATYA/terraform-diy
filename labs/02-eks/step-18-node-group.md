# 18-node-group — Node Group

**Adds:** The EKS managed node group creates one EC2 worker and can scale to two.

**Requires:** Steps 13–17

**Important:** Run Terraform from this lab folder. Do not run Terraform from a step subfolder. This folder contains the provider and variable declarations required by the resource.

From the lab folder, activate this component file:

```bash
cp step-18-node-group.tf.example step-18-node-group.tf
terraform plan
terraform apply
```

Read the plan before applying. Continue to the next numbered step only after this step succeeds.
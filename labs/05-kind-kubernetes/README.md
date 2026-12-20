# Lab 05 — Manage Kubernetes resources with Terraform and kind

Use a local [kind](https://kind.sigs.k8s.io/) cluster as the Kubernetes API, then use Terraform to create a namespace, ConfigMap, Deployment, and Service. The cluster must exist before Terraform initializes the Kubernetes provider. Terraform manages the Kubernetes resources in this lab; the `kind` command manages the local cluster itself. This lab pins Kubernetes provider 3.6.0.

## Prerequisites

Install Docker, `kind`, `kubectl`, and Terraform on the machine where you will run this lab. Follow the [kind quick start](https://kind.sigs.k8s.io/docs/user/quick-start/) to install kind and kubectl.

## Create or select the local cluster

Create the cluster once:

```bash
kind create cluster --name docker-desktop
```

If you already created it, skip that command. Confirm the current context and node are ready:

```bash
kubectl config current-context
kubectl --context kind-docker-desktop get nodes
```

The context should be `kind-docker-desktop`. The provider uses `~/.kube/config` by default; change `kubeconfig_path` in `terraform.tfvars` if your kubeconfig is stored elsewhere.

## Create Kubernetes resources incrementally

From this folder, copy the example inputs and initialize Terraform:

```bash
cp terraform.tfvars.example terraform.tfvars
terraform init
```

Activate one resource file at a time. After each copy, run `terraform plan`, review it, and run `terraform apply`:

| Order | Resource | File to activate |
|---|---|---|
| 1 | Namespace | `cp namespace.tf.example namespace.tf` |
| 2 | ConfigMap with the page content | `cp configmap.tf.example configmap.tf` |
| 3 | NGINX Deployment mounting the ConfigMap | `cp deployment.tf.example deployment.tf` |
| 4 | ClusterIP Service | `cp service.tf.example service.tf` |

Keep each activated `.tf` file in this folder as you continue. Terraform references ensure the namespace exists before namespaced resources and the ConfigMap exists before the Deployment. The Service selects pods by the same labels that the Deployment assigns to its pods.

Inspect the resources:

```bash
kubectl --context kind-docker-desktop get all -n terraform-demo
kubectl --context kind-docker-desktop get configmap web-content -n terraform-demo -o yaml
```

To open the local service, run the port-forward command printed by `terraform output port_forward_command`. In another terminal, run `curl http://localhost:8080`.

## Clean up

From this folder, run `terraform destroy` and review the plan. After Terraform removes the Kubernetes resources, delete the local cluster:

```bash
kind delete cluster --name docker-desktop
```

## References

- [HashiCorp Kubernetes provider](https://registry.terraform.io/providers/hashicorp/kubernetes/latest/docs)
- [HashiCorp Kubernetes provider tutorial](https://developer.hashicorp.com/terraform/tutorials/kubernetes/kubernetes-provider)
- [kind quick start](https://kind.sigs.k8s.io/docs/user/quick-start/)

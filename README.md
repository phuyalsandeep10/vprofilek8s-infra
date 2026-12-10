# Vprofile EKS Infrastructure#

Terraform configuration for an Amazon EKS cluster and its supporting AWS resources.

## What it creates

- A VPC with two public subnets across two available Availability Zones.
- An internet gateway and public routing; no private subnets or NAT gateways.
- An EKS cluster and managed node group using `c7i-flex.large` instances.
- An EBS CSI Driver EKS add-on with IAM Roles for Service Accounts (IRSA).
- An S3 Terraform backend using bucket `vprobuc-100` in `ap-southeast-2`.

Worker nodes use public subnets with public IP assignment. The EKS API endpoint is public.

## Prerequisites

- Terraform 1.5 or later.
- AWS CLI credentials configured for an identity with permission to manage the required EKS, EC2, and IAM resources.
- The backend S3 bucket `vprobuc-100` must already exist in `ap-southeast-2`, and your identity must be able to access it.

## Deploy

From this directory, initialize the backend, check the configuration, review the plan, and apply:

```sh
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

Terraform prints the cluster endpoint, name, and ARN as outputs. To configure `kubectl` after deployment:

```sh
aws eks update-kubeconfig \
  --region ap-southeast-2 \
  --name "$(terraform output -raw cluster_name)"
kubectl get nodes
```

## Argo CD ingress manifest

`argocd-ingress.yaml` is a separate Kubernetes manifest for an internet-facing AWS Application Load Balancer. It requires Argo CD to be installed in the `argocd` namespace and the AWS Load Balancer Controller to be installed and configured in the cluster. Terraform does not install either component.

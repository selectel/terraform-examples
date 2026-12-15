# Cluster in your own subnet (v2)

This environment will create a Selectel Cloud Project with a user, a network with a router, and a single MKS Cluster
with a nodegroup based on local disks in that network, using the `selectel_mks_cluster_v2` and `selectel_mks_nodegroup_v2` resources.
The subnet has DHCP disabled, because Managed Kubernetes does not support DHCP in the cluster subnet.

# Example usage

```sh
terraform init

env \
  TF_VAR_username="USER" \
  TF_VAR_password="PASSWORD" \
  TF_VAR_domain_name="ACCOUNT_ID" \
  TF_VAR_user_password="xxx" \
  terraform apply

terraform output -raw kubeconfig > kubeconfig.yaml
```

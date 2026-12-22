# Cluster with one nodegroup (v2)

This environment will create a Selectel Cloud Project with a single MKS Cluster with one nodegroup,
using the `selectel_mks_cluster_v2` and `selectel_mks_nodegroup_v2` resources.

# Example usage

```sh
terraform init

env \
  TF_VAR_username="USER" \
  TF_VAR_password="PASSWORD" \
  TF_VAR_domain_name="ACCOUNT_ID" \
  terraform apply

terraform output -raw kubeconfig > kubeconfig.yaml
```

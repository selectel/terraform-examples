# Cluster with one dedicated nodegroup (v2)

This environment will create a Selectel Cloud Project with a single MKS Cluster with one nodegroup of dedicated servers,
using the `selectel_mks_cluster_v2` and `selectel_mks_nodegroup_v2` resources. The server configuration and the price plan
come from the `selectel_dedicated_location_v1`, `selectel_dedicated_configuration_v1` and `selectel_dedicated_price_plan_v1` data sources.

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

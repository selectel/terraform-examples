# Cluster with one nodegroup (v2)

This environment will create a Selectel Cloud Project with a single MKS Cluster with one nodegroup,
using the `selectel_mks_cluster_v2` and `selectel_mks_nodegroup_v2` resources.
It is the [cluster_one_nodegroup](../cluster_one_nodegroup) example on the
[cluster_v2](../../../modules/mks/cluster_v2) and [nodegroup_v2](../../../modules/mks/nodegroup_v2) modules.

To set your own ranges for the node subnet, the pods and the services, pass `subnet_cidr`, `kube_pods_cidr`
and `kube_service_cidr`, for example, `TF_VAR_kube_pods_cidr="10.12.0.0/16"`. If omitted, the API uses its defaults.
The ranges cannot be changed after the cluster is created.

The kubeconfig of the cluster is a sensitive output. Save it with:

```sh
terraform output -raw kubeconfig > kubeconfig.yaml
```

To move an existing cluster from the `_v1` resources, see [migrate_cluster_v1_to_v2](../migrate_cluster_v1_to_v2).

# Example usage

```sh
terraform init

env \
  TF_VAR_username="USER" \
  TF_VAR_password="PASSWORD" \
  TF_VAR_domain_name="ACCOUNT_ID" \
  terraform apply
```

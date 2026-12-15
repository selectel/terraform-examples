# Cluster in your own subnet (v2)

This environment will create a Selectel Cloud Project with a user, a network with a subnet and a router
with an external gateway, and a single MKS Cluster with one nodegroup in that subnet,
using the `selectel_mks_cluster_v2` and `selectel_mks_nodegroup_v2` resources. The nodes use local disks.
It is the [cluster_one_nodegroup_with_net_infra](../cluster_one_nodegroup_with_net_infra) example on the
[cluster_v2](../../../modules/mks/cluster_v2) and [nodegroup_v2](../../../modules/mks/nodegroup_v2) modules.

  * The subnet has DHCP disabled: Managed Kubernetes does not support DHCP in the cluster subnet.

  * The subnet has DNS servers set in `dns_nameservers`, and the router gives the nodes access to the Internet.

  * With `network_id` and `subnet_id` set, the API does not create a network and a router for the cluster,
  and `subnet_cidr` of the cluster is not used.

The kubeconfig of the cluster is a sensitive output. Save it with:

```sh
terraform output -raw kubeconfig > kubeconfig.yaml
```

# Example usage

```sh
terraform init

env \
  TF_VAR_username="USER" \
  TF_VAR_password="PASSWORD" \
  TF_VAR_domain_name="ACCOUNT_ID" \
  TF_VAR_user_password="xxx" \
  terraform apply
```

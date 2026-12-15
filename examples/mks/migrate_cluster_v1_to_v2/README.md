# Move a cluster from _v1 to _v2

This example is the [cluster_one_nodegroup](../cluster_one_nodegroup) example after the move from
`selectel_mks_cluster_v1` and `selectel_mks_nodegroup_v1` to `selectel_mks_cluster_v2` and `selectel_mks_nodegroup_v2`.
The `moved` blocks in `main.tf` change only the Terraform state: the cluster, its nodegroups and nodes stay as they are.
It needs Terraform 1.8.0 or later.

The argument mapping, the checks before `terraform apply` and the path for earlier Terraform versions are in the provider guide
[Migrating Managed Kubernetes resources from _v1 to _v2](https://registry.terraform.io/providers/selectel/selectel/latest/docs/guides/migrating_mks_to_v2).

## Move

Current provider versions require `auth_region` and `auth_url` in the provider block, or the `OS_REGION_NAME`
and `OS_AUTH_URL` environment variables. Add them before the move if the `_v1` configuration has none.

1. Write down the `kube_version` of the cluster from the `_v1` state and pass it as `TF_VAR_kube_version`.
The default version of the kube versions data source can be higher than the version the cluster runs,
and the plan would then upgrade the cluster:

    ```sh
    terraform state show module.kubernetes_cluster.selectel_mks_cluster_v1.cluster_1
    ```

2. Switch the module sources from `modules/mks/cluster` and `modules/mks/nodegroup` to
`modules/mks/cluster_v2` and `modules/mks/nodegroup_v2`. In the cluster module, `region` is now `pool`
and `workers_type` is `"CLOUD"`. In the nodegroup module, `availability_zone` is now `segment` and `region` is now `pool`.
Remove `keypair_name` and `affinity_policy`, and pass `null` instead of `""` for unset values such as `network_id`,
`subnet_id` and `maintenance_window_start`. For a cluster with `zonal = true`, set `cluster_type = "BASIC"` and
`enable_patch_version_auto_upgrade = false`.

3. Add the `moved` blocks from `main.tf`, one for the cluster and one for each of its nodegroups, and run
`terraform plan` with refresh enabled. Every resource must show `has moved to` and no changes. Then run `terraform apply`.

# Example usage

```sh
terraform init -upgrade

env \
  TF_VAR_username="USER" \
  TF_VAR_password="PASSWORD" \
  TF_VAR_domain_name="ACCOUNT_ID" \
  TF_VAR_kube_version="KUBE_VERSION" \
  terraform plan
```

# Nodegroup v2

Terraform module for creating a single Selectel MKS cloud or dedicated nodegroup with the `selectel_mks_nodegroup_v2` resource.
It replaces the [nodegroup](../nodegroup) module, which uses `selectel_mks_nodegroup_v1`.

The nodegroup is a dedicated one when `dedicated_nodegroup_config` is set, and a cloud one otherwise.
A dedicated nodegroup needs a cluster with `workers_type = "DEDICATED"`.
The cloud variables `cpus`, `ram_mb`, `volume_gb` and `volume_type` are ignored for a dedicated nodegroup.

## Variables

  * `cluster_id` - ID of the associated MKS cluster. A cloud nodegroup needs a cluster with `workers_type = "CLOUD"`,
  a dedicated one a cluster with `workers_type = "DEDICATED"`.

  * `project_id` - (Optional) ID of the Cloud project of the cluster. If omitted, the `project_id` of the provider configuration is used.

  * `pool` - The pool of the cluster, for example, `ru-9`.

  * `segment` - A pool segment for all nodes in the nodegroup, for example, `ru-9a`.
  For a dedicated nodegroup, the dedicated server location, for example, `SPB-3`.

  * `nodes_count` - Count of worker nodes in the nodegroup (Default: 1).

  * `enable_autoscale` - (Optional) Enables autoscaling of the nodegroup between `autoscale_min_nodes` and `autoscale_max_nodes`.
  Dedicated nodegroups do not support autoscaling.

  * `autoscale_min_nodes`, `autoscale_max_nodes` - (Optional) Limits of the node count, required with `enable_autoscale = true`.

  * `preemptible` - (Optional) Uses preemptible nodes (Default: false). Cloud nodegroups only.

  * `flavor_id` - (Optional) ID of the flavor of the nodes. With a flavor set, `cpus`, `ram_mb` and `volume_gb` are ignored.

  * `cpus` - CPU count for each node (Default: 1).

  * `ram_mb` - RAM count for each node (MB) (Default: 4096).

  * `volume_gb` - Volume size for each node (GB) (Default: 20).

  * `volume_type` - (Optional) An OpenStack blockstorage volume type for each node in the `<volume_type>.<segment>` format, for example, `fast.ru-9a`.

  * `local_volume` - (Optional) Puts the nodes on local disks instead of network volumes. With `true`, leave `volume_type` unset.

  * `dedicated_nodegroup_config` - (Optional) Dedicated server configuration of the nodes. Changing it creates a new node group.
  An object with:
    * `service_uuid` - ID of the dedicated server configuration, from the `configurations[].id` attribute
    of the `selectel_dedicated_configuration_v1` data source.
    * `price_plan_uuid` - ID of the price plan of the servers, from the `price_plans[].id` attribute
    of the `selectel_dedicated_price_plan_v1` data source.
    * `root_size_gb` - (Optional) Size of the root partition of each server in GB (Default: 100).
    * `create_storage_partition` - (Optional) Turns the disk space left after the root partition into a storage partition on each server (Default: true).
    * `currency` - (Optional) Balance that pays for the servers: `main` or `bonus` (Default: `main`).

  * `cidr` - (Optional) CIDR of the dedicated nodegroup network, a private `/24` network, for example, `10.20.30.0/24`.
  Dedicated nodegroups only.

  * `user_data` - (Optional) Base64-encoded script that worker nodes run on the first boot. Changing this creates a new node group. Learn more about [User data](https://docs.selectel.ru/en/cloud/managed-kubernetes/node-groups/user-data/).

  * `install_nvidia_device_plugin` - (Optional) Enables or disables installation of the NVIDIA Device Plugin and GPU drivers.
  If omitted, it is enabled for flavors with GPU. Learn more about [manual installation of GPU drivers](https://docs.selectel.ru/en/cloud/managed-kubernetes/node-groups/install-gpu-drivers/).

  * `labels` - (Optional) Map of user-defined Kubernetes labels, that will be applied for each node in the group.

  * `taints` - (Optional) List of user-defined Kubernetes taints, that will be applied for each node in the group.
  Each taint is an object with `key`, `value` and `effect`.

## Outputs

  * `nodegroup_id` - ID of the created MKS nodegroup in the `<cluster_id>/<nodegroup_id>` format.

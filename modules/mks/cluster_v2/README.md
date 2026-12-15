# Cluster v2

Terraform module for creating a single Selectel MKS cluster with the `selectel_mks_cluster_v2` resource.
It replaces the [cluster](../cluster) module, which uses `selectel_mks_cluster_v1`.

## Variables

  * `cluster_name` - The name of the cluster (Default: "cluster-1").

  * `project_id` - An associated Selectel Cloud project.

  * `pool` - A Selectel Cloud pool of where the cluster is located, for example, `ru-9`.

  * `kube_version` - The current Kubernetes version of the cluster in the `x.y.z` format.

  * `cluster_type` - (Optional) The type of the cluster: `BASIC`, `HIGH_AVAILABILITY` or `HIGH_AVAILABILITY_MULTI_AZ`.
  If omitted, the provider default `HIGH_AVAILABILITY` is used.

  * `workers_type` - The type of the worker nodes the cluster accepts: `CLOUD` or `DEDICATED` (Default: "CLOUD").
  Use `CLOUD` for a cluster created by `selectel_mks_cluster_v1`.

  * `enable_autorepair` - (Optional) Reflects if worker nodes are allowed to be reinstalled automatically.
  If omitted, the API enables it for a `CLOUD` cluster. Dedicated clusters do not support it.

  * `enable_patch_version_auto_upgrade` - (Optional) Specifies if Kubernetes patch version of the cluster is allowed
  to be upgraded automatically. If omitted, it is enabled for all cluster types except `BASIC`.

  * `network_id` - (Optional) An OpenStack Networking service network ID.

  * `subnet_id` - (Optional) An OpenStack Networking service subnet ID.

  * `subnet_cidr` - (Optional) CIDR of the node subnet that the API creates for a `CLOUD` cluster, for example, `10.223.0.0/16`.
  Cannot be set together with `network_id` or `subnet_id`.

  * `cloud_subnet_cidr` - (Optional) CIDR of the cloud subnet of the master nodes of a `DEDICATED` cluster.

  * `kube_pods_cidr` - (Optional) Private IPv4 range of the pods, from `/12` to `/16`, for example, `10.12.0.0/16`.

  * `kube_service_cidr` - (Optional) Private IPv4 range of the Kubernetes services, for example, `10.112.0.0/12`.

  * `maintenance_window_start` - (Optional) UTC time in "hh:mm:ss" format of when the cluster will start its maintenance tasks.

  * `enable_audit_logs` - (Optional) Enables or disables collection of audit logs, sent as `kubernetes_options.audit_logs.enabled`. Learn how to [configure export of audit logs to a logging system](https://docs.selectel.ru/en/cloud/managed-kubernetes/clusters/logs/#configure-export-of-audit-logs).

    * `false` (default) - Audit logs are not collected and are not available for export;

    * `true` - Audit logs are collected and available for export.

  * `private_kube_api` - (Optional) Makes the Kube API available only from the cluster network (Default: false).
  Changing it creates a new cluster.

  * `cni_type` - (Optional) CNI of the cluster: `CALICO` or `CILIUM` (Default: `CALICO`).

  * `cni_cilium_settings` - (Optional) Cilium settings, only with `cni_type = "CILIUM"`. An object with
  optional `envoy_daemonset` and `hubble_relay` booleans.

  * `feature_gates` - (Optional) Set of Kubernetes feature gates to enable. The available ones come from the
  `selectel_mks_feature_gates_v2` data source.

  * `admission_controllers` - (Optional) Set of admission controllers to enable. The available ones come from the
  `selectel_mks_admission_controllers_v2` data source.

  * `oidc` - (Optional) OpenID Connect provider of the cluster. An object with `provider_name`, `issuer_url`, `client_id`
  and optional `enabled` (Default: true), `username_claim`, `groups_claim` and `ca_certs`.

## Outputs

  * `cluster_id` - ID of the created MKS cluster.

  * `project_id` - ID of the Cloud project of where the cluster is located.

  * `pool` - Cloud pool of where the cluster is located.

  * `kubeconfig` - Raw kubeconfig of the cluster from the `selectel_mks_kubeconfig_v2` data source. Sensitive:
  read it with `terraform output -raw kubeconfig`.

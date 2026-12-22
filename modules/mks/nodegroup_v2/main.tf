resource "selectel_mks_nodegroup_v2" "nodegroup_1" {
  cluster_id  = var.cluster_id
  project_id  = var.project_id
  pool        = var.pool
  segment     = var.segment
  nodes_count = var.nodes_count

  enable_autoscale    = var.enable_autoscale
  autoscale_min_nodes = var.autoscale_min_nodes
  autoscale_max_nodes = var.autoscale_max_nodes
  preemptible         = var.preemptible

  # Exactly one of the two configs is set: a dedicated one when given, a cloud one otherwise.
  cloud_nodegroup_config = var.dedicated_nodegroup_config == null ? {
    flavor_id    = var.flavor_id
    cpus         = var.flavor_id == null ? var.cpus : null
    ram_mb       = var.flavor_id == null ? var.ram_mb : null
    volume_gb    = var.flavor_id == null ? var.volume_gb : null
    volume_type  = var.volume_type
    local_volume = var.local_volume
  } : null

  dedicated_nodegroup_config = var.dedicated_nodegroup_config
  cidr                       = var.cidr

  user_data                    = var.user_data
  install_nvidia_device_plugin = var.install_nvidia_device_plugin
  labels                       = var.labels
  taints                       = var.taints
}

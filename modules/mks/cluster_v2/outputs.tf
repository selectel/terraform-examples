output "cluster_id" {
  value = selectel_mks_cluster_v2.cluster_1.id
}

output "project_id" {
  value = selectel_mks_cluster_v2.cluster_1.project_id
}

output "pool" {
  value = selectel_mks_cluster_v2.cluster_1.pool
}

output "kubeconfig" {
  value     = data.selectel_mks_kubeconfig_v2.kubeconfig.raw_config
  sensitive = true
}

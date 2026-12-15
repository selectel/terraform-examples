resource "selectel_mks_cluster_v2" "cluster_1" {
  name                              = var.cluster_name
  project_id                        = var.project_id
  pool                              = var.pool
  kube_version                      = var.kube_version
  cluster_type                      = var.cluster_type
  workers_type                      = var.workers_type
  enable_autorepair                 = var.enable_autorepair
  enable_patch_version_auto_upgrade = var.enable_patch_version_auto_upgrade
  network_id                        = var.network_id
  subnet_id                         = var.subnet_id
  subnet_cidr                       = var.subnet_cidr
  cloud_subnet_cidr                 = var.cloud_subnet_cidr
  kube_pods_cidr                    = var.kube_pods_cidr
  kube_service_cidr                 = var.kube_service_cidr
  maintenance_window_start          = var.maintenance_window_start
  kubernetes_options = {
    audit_logs = {
      enabled = var.enable_audit_logs
    }
  }
}

data "selectel_mks_kubeconfig_v2" "kubeconfig" {
  cluster_id = selectel_mks_cluster_v2.cluster_1.id
  project_id = selectel_mks_cluster_v2.cluster_1.project_id
  pool       = selectel_mks_cluster_v2.cluster_1.pool
}

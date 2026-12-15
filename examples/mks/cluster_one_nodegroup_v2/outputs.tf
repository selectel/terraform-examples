output "kubeconfig" {
  value     = module.kubernetes_cluster.kubeconfig
  sensitive = true
}

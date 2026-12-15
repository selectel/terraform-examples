# Initialize Selectel provider with service user credentials.
provider "selectel" {
  username    = var.username
  password    = var.password
  domain_name = var.domain_name
  auth_region = var.pool
  auth_url    = var.auth_url
}

# Initialize OpenStack provider with the user of the created project.
provider "openstack" {
  auth_url            = var.auth_url
  user_name           = var.project_user_name
  tenant_name         = var.project_name
  password            = var.user_password
  project_domain_name = var.domain_name
  user_domain_name    = var.domain_name
  region              = var.pool
}

module "project_with_user" {
  source = "../../../modules/cloud/project_with_user"

  project_name      = var.project_name
  project_user_name = var.project_user_name
  user_password     = var.user_password
}

# Network, subnet and router with an external gateway. Managed Kubernetes does not support DHCP in the subnet.
module "nat" {
  source = "../../../modules/cloud/nat"

  subnet_cidr     = var.subnet_cidr
  dns_nameservers = var.dns_nameservers
  enable_dhcp     = false

  depends_on = [
    module.project_with_user
  ]
}

data "selectel_mks_kube_versions_v2" "versions" {
  project_id = module.project_with_user.project_id
  pool       = var.pool
}

module "kubernetes_cluster" {
  source = "../../../modules/mks/cluster_v2"

  cluster_name                      = var.cluster_name
  project_id                        = module.project_with_user.project_id
  pool                              = var.pool
  kube_version                      = data.selectel_mks_kube_versions_v2.versions.default_version
  enable_autorepair                 = var.enable_autorepair
  enable_patch_version_auto_upgrade = var.enable_patch_version_auto_upgrade
  network_id                        = module.nat.network_id
  subnet_id                         = module.nat.subnet_id
  maintenance_window_start          = var.maintenance_window_start
  enable_audit_logs                 = var.enable_audit_logs

  # Wait for the router interface too: the nodes reach the Internet through it on the first boot.
  depends_on = [
    module.nat
  ]
}

module "kubernetes_nodegroup" {
  source = "../../../modules/mks/nodegroup_v2"

  cluster_id  = module.kubernetes_cluster.cluster_id
  project_id  = module.kubernetes_cluster.project_id
  pool        = module.kubernetes_cluster.pool
  segment     = var.segment
  nodes_count = var.nodes_count
  cpus        = var.cpus
  ram_mb      = var.ram_mb
  volume_gb   = var.volume_gb
  volume_type = var.volume_type
}

variable "username" {}

variable "password" {}

variable "domain_name" {}

variable "auth_url" {
  default = "https://cloud.api.selcloud.ru/identity/v3"
}

variable "project_name" {
  default = "tf-project"
}

variable "project_user_name" {
  default = "tf-user"
}

variable "user_password" {}

variable "cluster_name" {
  default = "tf-cluster"
}

variable "pool" {
  default = "ru-9"
}

variable "subnet_cidr" {
  default = "192.168.0.0/24"
}

variable "dns_nameservers" {
  default = [
    "188.93.16.19",
    "188.93.17.19",
  ]
}

variable "enable_autorepair" {
  default = true
}

variable "enable_patch_version_auto_upgrade" {
  default = true
}

variable "maintenance_window_start" {
  default = null
}

variable "enable_audit_logs" {
  default = false
}

variable "segment" {
  default = "ru-9a"
}

variable "nodes_count" {
  default = 2
}

variable "cpus" {
  default = 2
}

variable "ram_mb" {
  default = 4096
}

variable "volume_gb" {
  default = 30
}

variable "volume_type" {
  default = "fast.ru-9a"
}

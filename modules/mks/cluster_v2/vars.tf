variable "cluster_name" {
  default = "cluster-1"
}

variable "project_id" {}

variable "pool" {}

variable "kube_version" {}

variable "cluster_type" {
  default = null
}

variable "workers_type" {
  default = "CLOUD"
}

variable "enable_autorepair" {
  default = null
}

variable "enable_patch_version_auto_upgrade" {
  default = null
}

variable "network_id" {
  default = null
}

variable "subnet_id" {
  default = null
}

variable "subnet_cidr" {
  default = null
}

variable "cloud_subnet_cidr" {
  default = null
}

variable "kube_pods_cidr" {
  default = null
}

variable "kube_service_cidr" {
  default = null
}

variable "maintenance_window_start" {
  default = null
}

variable "enable_audit_logs" {
  default = false
}

variable "private_kube_api" {
  default = null
}

variable "cni_type" {
  default = null
}

variable "cni_cilium_settings" {
  type = object({
    envoy_daemonset = optional(bool)
    hubble_relay    = optional(bool)
  })
  default = null
}

variable "feature_gates" {
  type    = set(string)
  default = null
}

variable "admission_controllers" {
  type    = set(string)
  default = null
}

variable "oidc" {
  type = object({
    enabled        = optional(bool, true)
    provider_name  = string
    issuer_url     = string
    client_id      = string
    username_claim = optional(string)
    groups_claim   = optional(string)
    ca_certs       = optional(string)
  })
  default = null
}

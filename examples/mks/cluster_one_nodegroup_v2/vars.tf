variable "username" {}

variable "password" {}

variable "domain_name" {}

variable "auth_url" {
  default = "https://cloud.api.selcloud.ru/identity/v3"
}

variable "project_name" {
  default = "tf-project"
}

variable "cluster_name" {
  default = "tf-cluster"
}

variable "pool" {
  default = "ru-9"
}

variable "enable_autorepair" {
  default = true
}

variable "enable_patch_version_auto_upgrade" {
  default = true
}

variable "network_id" {
  default = null
}

variable "subnet_id" {
  default = null
}

# Ranges of the node subnet, the pods and the services. If omitted, the API uses its defaults.
variable "subnet_cidr" {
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

variable "segment" {
  default = "ru-9a"
}

variable "nodes_count" {
  default = 3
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

variable "user_data" {
  default = "IyEvYmluL2Jhc2ggLXYKYXB0IC15IHVwZGF0ZQphcHQgLXkgaW5zdGFsbCBtdHI="
}

variable "install_nvidia_device_plugin" {
  default = false
}

variable "labels" {
  default = {
    "label1" : "value1",
    "label2" : "value2"
  }
}

variable "taints" {
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  default = [{
    effect = "NoSchedule"
    key    = "key3"
    value  = "value3"
    },
    {
      effect = "NoSchedule"
      key    = "key2"
      value  = "value2"
  }]
}

variable "enable_audit_logs" {
  default = false
}

# The feature gates and admission controllers available for a Kubernetes version come from the
# selectel_mks_feature_gates_v2 and selectel_mks_admission_controllers_v2 data sources.
variable "feature_gates" {
  type    = set(string)
  default = null
}

variable "admission_controllers" {
  type    = set(string)
  default = null
}

# Set provider_name, issuer_url and client_id of your OpenID Connect provider to enable OIDC.
variable "oidc" {
  type = object({
    provider_name  = string
    issuer_url     = string
    client_id      = string
    username_claim = optional(string)
    groups_claim   = optional(string)
  })
  default = null
}

variable "cni_type" {
  default = "CILIUM"
}

variable "cni_cilium_settings" {
  default = {
    hubble_relay = true
  }
}

variable "private_kube_api" {
  default = false
}

variable "enable_autoscale" {
  default = true
}

variable "autoscale_min_nodes" {
  default = 1
}

variable "autoscale_max_nodes" {
  default = 3
}

variable "preemptible" {
  default = false
}

# NAT

Terraform module to create a NAT objects in project

## Variables

  * `router_external_net_name` - OpenStack Networking external Network reference (Default: "external-network").

  * `router_name` - OpenStack Networking Router name (Default: "router_1").

  * `network_name` - OpenStack Networking Network name (Default: "network_1").

  * `subnet_cidr` - OpenStack Networking Subnet CIDR (Default: "192.168.0.0/24").

  * `dns_nameservers` - DNS servers of the subnet (Default: Selectel DNS servers "188.93.16.19" and "188.93.17.19").

  * `enable_dhcp` - Enables or disables DHCP in the subnet (Default: true). Set `false` for a subnet of a Managed Kubernetes cluster.

## Outputs

  * `router_id` - UUID of the created router.

  * `network_id` - UUID of the created network.

  * `subnet_id` - UUID of the created subnet.
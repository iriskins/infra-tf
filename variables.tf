variable "vpcs" {
  description = "List of VPC"

  type  = list(object({
    name  = string
    cidr =  optional(string, "")
    secondary_cidr = optional(list(string), [])
    enable_dns_support  = optional(bool, true)
    enable_dns_hostnames  = optional(bool, false)
    instance_tenancy = optional(string)
    enable_network_address_usage_metrics  = optional(bool)
    secondary_ipv6_cidr_blocks = optional(list(string), [])
    assign_generated_ipv6_cidr_block = optional(bool)
    ipv4_ipam_pool_id = optional(string)
    ipv6_netmask_length = optional(string)
    ipv6_ipam_pool_id = optional(string)
    ipv4_netmask_length = optional(string)
    ipv6_cidr_block = optional(string)
    ipv6_cidr_block_network_border_group = optional(string)
    dhcp_options  = list(object({
      name  = string
      domain_name = optional(string, "")
      domain_name_servers = optional(list(string), [])
    }))
    subnets = optional(list(object({
      name = string
      cidr = optional(string)
      assign_ipv6_address_on_creation = optional(bool)
      availability_zone = optional(string)
      availability_zone_id = optional(string)
      customer_owned_ipv4_pool = optional(string)
      enable_dns64 = optional(bool)
      enable_lni_at_device_index = optional(string)
      enable_resource_name_dns_aaaa_record_on_launch = optional(bool)
      enable_resource_name_dns_a_record_on_launch = optional(bool)
      ipv6_cidr_block = optional(string)
      ipv6_native = optional(bool)
      ipv4_ipam_pool_id = optional(string)
      ipv4_netmask_length = optional(string)
      ipv6_ipam_pool_id = optional(string)
      ipv6_netmask_length = optional(string)
      map_customer_owned_ip_on_launch = optional(bool)
      map_public_ip_on_launch = optional(bool)
      outpost_arn = optional(string)
      private_dns_hostname_type_on_launch = optional(string)
    })), [])
  }))
}

variable "instances" {
  type = list(object({
    name = string
    ami = string
    instance_type = string
    key_name  = string
    subnet_id = optional(string)
  }))
}

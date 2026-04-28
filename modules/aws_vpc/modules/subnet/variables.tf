variable "vpc_id" {
  type = string
  description = "VPC id"
  default = ""
}

############################################################
# Subnets
############################################################
variable "subnets" {
  type =  list(object({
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
  }))
  description = "VPC subnets"
  default = []
}

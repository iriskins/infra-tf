############################################################
# VPC
############################################################
variable "cidr" {
  type = string
  description = "Primary CIDR block for the VPC"
  default = null
}

variable "secondary_cidr" {
  type = list(string)
  description = "List of additional vpc cidr blocks to associate with the VPC"
  default = []
}

variable "name" {
  type = string
  description = "VPC name"
  default = ""
}

variable "instance_tenancy" {
  description = "A tenancy option for instances launched into the VPC"
  type        = string
  default     = "default"
}

variable "enable_dns_support" {
  type = bool
  description = "Attribute determines whether DNS resolution through the Amazon DNS server is supported for the VPC."
  default = true
}

variable "enable_dns_hostnames" {
  type = bool
  description = "Attribute determines whether instances launched in the VPC receive public DNS hostnames that correspond to their public IP addresses."
  default = false
}

variable "enable_network_address_usage_metrics" {
	type =  bool
	description = "Indicates whether Network Address Usage metrics are enabled for your VPC. Defaults to false."
	default = false
}

variable "ipv4_ipam_pool_id" {
	type =  string
	description = "The ID of an IPv4 IPAM pool you want to use for allocating this VPC's CIDR. IPAM is a VPC feature that you can use to automate your IP address management workflows including assigning, tracking, troubleshooting, and auditing IP addresses across AWS Regions and accounts. Using IPAM you can monitor IP address usage throughout your AWS Organization."
	default = null
}

variable "ipv4_netmask_length" {
	type =  string
	description = "The netmask length of the IPv4 CIDR you want to allocate to this VPC. Requires specifying a ipv4_ipam_pool_id."
	default = ""
}

variable "ipv6_cidr_block" {
	type =  string
	description = "IPv6 CIDR block to request from an IPAM Pool. Can be set explicitly or derived from IPAM using ipv6_netmask_length."
	default = null
}

variable "secondary_ipv6_cidr_blocks" {
  type = list(string)
  description = "List of additional vpc ipv6 cidr blocks to associate with the VPC"
  default = []
}

variable "ipv6_ipam_pool_id" {
	type =  string
	description = "IPAM Pool ID for a IPv6 pool. Conflicts with assign_generated_ipv6_cidr_block."
	default = null
}

variable "ipv6_netmask_length" {
	type =  string
	description = "Netmask length to request from IPAM Pool. Conflicts with ipv6_cidr_block. This can be omitted if IPAM pool as a allocation_default_netmask_length set. Valid values are from 44 to 60 in increments of 4."
	default = ""
}

variable "ipv6_cidr_block_network_border_group" {
	type =  string
	description = "By default when an IPv6 CIDR is assigned to a VPC a default ipv6_cidr_block_network_border_group will be set to the region of the VPC. This can be changed to restrict advertisement of public addresses to specific Network Border Groups such as LocalZones."
	default = ""
}

variable "assign_generated_ipv6_cidr_block" {
	type =  bool
	description = "Requests an Amazon-provided IPv6 CIDR block with a /56 prefix length for the VPC. You cannot specify the range of IP addresses, or the size of the CIDR block. Default is false. Conflicts with ipv6_ipam_pool_id"
	default = false
}

############################################################
# DHCP Options
############################################################
variable "dhcp_options" {
  type = list(object({
    name  = string
    domain_name = optional(string)
    domain_name_servers = optional(list(string), ["AmazonProvidedDNS"])
  }))
  description = "The list of dhcp options"
  default = []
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

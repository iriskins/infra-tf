module "aws_vpc" {
  source = "./modules/aws_vpc"

  for_each = {
    for o in var.vpcs : o.name => o
  }

  name = each.value.name
  cidr = each.value.cidr
  secondary_cidr = each.value.secondary_cidr
  enable_dns_support = each.value.enable_dns_support
  enable_dns_hostnames = each.value.enable_dns_hostnames
  dhcp_options = each.value.dhcp_options
  subnets = each.value.subnets
  ipv6_cidr_block = each.value.ipv6_cidr_block
  ipv6_cidr_block_network_border_group = each.value.ipv6_cidr_block_network_border_group
  ipv4_netmask_length = each.value.ipv4_netmask_length
  ipv6_ipam_pool_id = each.value.ipv6_ipam_pool_id
  ipv6_netmask_length = each.value.ipv6_netmask_length
  ipv4_ipam_pool_id = each.value.ipv4_ipam_pool_id
  instance_tenancy = each.value.instance_tenancy
  enable_network_address_usage_metrics = each.value.enable_network_address_usage_metrics
  secondary_ipv6_cidr_blocks = each.value.secondary_ipv6_cidr_blocks
  assign_generated_ipv6_cidr_block = each.value.assign_generated_ipv6_cidr_block
}

module "aws_instance" {
  source = "./modules/aws_instance"
}

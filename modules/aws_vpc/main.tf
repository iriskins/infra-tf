resource "aws_vpc" "this" {
  enable_dns_support = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  cidr_block = var.cidr
  instance_tenancy = var.instance_tenancy
  enable_network_address_usage_metrics  = var.enable_network_address_usage_metrics
  ipv4_ipam_pool_id = var.ipv4_ipam_pool_id
  ipv6_netmask_length = var.ipv6_netmask_length
  ipv6_ipam_pool_id = var.ipv6_ipam_pool_id
  ipv4_netmask_length = var.ipv4_netmask_length
  ipv6_cidr_block = var.ipv6_cidr_block
  ipv6_cidr_block_network_border_group = var.ipv6_cidr_block_network_border_group
  assign_generated_ipv6_cidr_block = var.assign_generated_ipv6_cidr_block

  tags = {
    Name = var.name
  }
}

resource "aws_vpc_ipv4_cidr_block_association" "this" {
  for_each = toset(var.secondary_cidr)

  cidr_block = each.value
  vpc_id = aws_vpc.this.id
}

resource "aws_vpc_ipv6_cidr_block_association" "this" {
  for_each = toset(var.secondary_ipv6_cidr_blocks)

  ipv6_cidr_block = each.value
  vpc_id = aws_vpc.this.id
}

resource "aws_default_vpc_dhcp_options" "this" {}

resource "aws_vpc_dhcp_options" "this" {
  for_each = { 
    for o in var.dhcp_options : md5(jsonencode(o)) => o
  }

  domain_name = each.value.domain_name
  domain_name_servers = each.value.domain_name_servers

  tags = {
    Name = each.key
  }
}

resource "aws_vpc_dhcp_options_association" "this" {
  for_each = aws_vpc_dhcp_options.this

  vpc_id = aws_vpc.this.id
  dhcp_options_id = each.value.id
}

module "subnet" {
  source = "./modules/subnet"

  vpc_id = aws_vpc.this.id
  subnets = var.subnets
}

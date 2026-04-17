resource "aws_vpc" "this" {
  enable_dns_support = var.vpc_enable_dns
  enable_dns_hostnames = var.vpc_enable_dns_hostnames
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_vpc_ipv4_cidr_block_association" "this" {
  for_each = toset(var.vpc_cidr_blocks)

  cidr_block = each.value
  vpc_id = aws_vpc.this.id
}

resource "aws_default_vpc_dhcp_options" "this" {}

resource "aws_vpc_dhcp_options" "this" {
  for_each = { for o in var.vpc_dhcp_options : o.name => o }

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

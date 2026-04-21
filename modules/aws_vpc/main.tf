resource "aws_vpc" "this" {
  enable_dns_support = var.enable_dns_support
  enable_dns_hostnames = var.enable_dns_hostnames
  cidr_block = var.cidr

  tags = {
    Name = var.name
  }
}

resource "aws_vpc_ipv4_cidr_block_association" "this" {
  for_each = toset(var.secondary_cidr)

  cidr_block = each.value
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

resource "aws_subnet" "this" {
  for_each = toset(var.subnets)

  vpc_id = aws_vpc.this.id
  cidr_block = each.value
}

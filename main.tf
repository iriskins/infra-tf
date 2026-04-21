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
}

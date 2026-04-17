module "aws_vpc" {
  for_each = { for o in var.vpcs : o.vpc_name => o}
  source = "./modules/aws_vpc"

  vpc_name = each.value.vpc_name
  vpc_cidr_block = each.value.vpc_cidr_block
  vpc_dhcp_options = each.value.vpc_dhcp_options
  vpc_enable_dns_hostnames = each.value.vpc_enable_dns_hostnames
  vpc_enable_dns = each.value.vpc_enable_dns
  vpc_cidr_blocks = each.value.vpc_cidr_blocks
}

module "aws_subnet" {
  source = "./modules/aws_subnet"
  aws_subnet_vpc_id = module.aws_vpc["VPC"].vpc_id
  aws_subnet_cidr_block = [
    "192.168.1.0/24",
    "192.168.2.0/24" 
  ]
}

vpcs = [{
    vpc_cidr_block = "192.168.0.0/16"
    vpc_name = "VPC"
    vpc_enable_dns = true
    vpc_enable_dns_hostnames = false
    vpc_dhcp_options = [ {
      name = "VPC main DHCP options"
      domain_name = "iriskin.ru"
      domain_name_servers = [ "8.8.8.8", "4.4.4.4" ]
    } ]
}]

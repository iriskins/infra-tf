vpcs = [{
    cidr = "192.168.0.0/16"
    name = "VPC"
    enable_dns_support = true
    enable_dns_hostnames = false
    dhcp_options = [{
      name = "VPC main DHCP options"
      domain_name = "iriskin.ru"
      domain_name_servers = [ "8.8.8.8", "4.4.4.4" ]
    }]
    subnets = [ "192.168.1.0/24" ]
}]

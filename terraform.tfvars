vpcs = [
	{
		cidr = "192.168.0.0/16"
		name = "VPC"
		enable_dns_support = true
		enable_dns_hostnames = false
		dhcp_options = [{
			name = "VPC main DHCP options"
			domain_name = "iriskin.ru"
			domain_name_servers = [ "8.8.8.8", "4.4.4.4" ]
		}]
		subnets = [
			{
				name = "pg-dev-eunorth1-az2-private"
				cidr = "192.168.1.0/24"
			}
		]
	}
]

instances = [
	{
		name = "pg01"
		ami = "ami-080254318c2d8932f"
		instance_type = "t3.micro"
		key_name = "iriskins"
		subnet_id = ""
	},
	{
		name = "pg02"
		ami = "ami-080254318c2d8932f"
		instance_type = "t3.micro"
		key_name = "iriskins"
		subnet_id = ""
	},
	{
		name = "pg03"
		ami = "ami-080254318c2d8932f"
		instance_type = "t3.micro"
		key_name = "iriskins"
		subnet_id = ""
	}
]

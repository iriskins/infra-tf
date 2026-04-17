variable "vpcs" {
  description = "List of VPC configurations"

  type  = list(object({
    vpc_name  = string
    vpc_cidr_block =  string
    vpc_cidr_blocks = optional(list(string), [])
    vpc_enable_dns  = optional(bool, true)
    vpc_enable_dns_hostnames  = optional(bool, false)
    vpc_dhcp_options  = list(object({
      name  = string
      domain_name = optional(string)
      domain_name_servers = optional(list(string),[])
    }))
  }))
}

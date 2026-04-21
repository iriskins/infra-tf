variable "vpcs" {
  description = "List of VPC"

  type  = list(object({
    name  = string
    cidr =  optional(string, "")
    secondary_cidr = optional(list(string), [])
    enable_dns_support  = optional(bool, true)
    enable_dns_hostnames  = optional(bool, false)
    dhcp_options  = list(object({
      name  = string
      domain_name = optional(string, "")
      domain_name_servers = optional(list(string), [])
    }))
    subnets = optional(list(string), [])
  }))
}

variable "vpc_cidr_block" {
  type = string
  description = "Primary CIDR block for the VPC"
  nullable = false
}

variable "vpc_cidr_blocks" {
  type = list(string)
  description = "list of additional vpc cidr blocks to associate with the VPC"
  default = []
}

variable "vpc_name" {
  type = string
  description = "VPC name"
  default = "default"
}

variable "vpc_enable_dns" {
  type = bool
  description = "attribute determines whether DNS resolution through the Amazon DNS server is supported for the VPC."
  default = true
}

variable "vpc_enable_dns_hostnames" {
  type = bool
  description = "attribute determines whether instances launched in the VPC receive public DNS hostnames that correspond to their public IP addresses."
  default = false
}

variable "vpc_dhcp_options" {
  type = list(object({
    name  = string
    domain_name = string
    domain_name_servers = list(string)
  }))
  description = "list of dhcp options objects"
  default = []
}

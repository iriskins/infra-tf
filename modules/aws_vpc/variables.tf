############################################################
# VPC
############################################################
variable "cidr" {
  type = string
  description = "Primary CIDR block for the VPC"
  default = "10.0.0.0/16"
}

variable "secondary_cidr" {
  type = list(string)
  description = "List of additional vpc cidr blocks to associate with the VPC"
  default = []
}

variable "name" {
  type = string
  description = "VPC name"
  default = ""
}

variable "instance_tenancy" {
  description = "A tenancy option for instances launched into the VPC"
  type        = string
  default     = "default"
}

variable "enable_dns_support" {
  type = bool
  description = "Attribute determines whether DNS resolution through the Amazon DNS server is supported for the VPC."
  default = true
}

variable "enable_dns_hostnames" {
  type = bool
  description = "Attribute determines whether instances launched in the VPC receive public DNS hostnames that correspond to their public IP addresses."
  default = false
}

############################################################
# DHCP Options
############################################################
variable "dhcp_options" {
  type = list(object({
    name  = string
    domain_name = optional(string)
    domain_name_servers = optional(list(string), ["AmazonProvidedDNS"])
  }))
  description = "The list of dhcp options"
  default = []
}

############################################################
# Subnets
############################################################
variable "subnets" {
  type =  list(string)
  description = "cidr block for aws subnet"
  default = []
}

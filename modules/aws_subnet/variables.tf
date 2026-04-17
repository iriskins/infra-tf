variable "aws_subnet_vpc_id" {
  type = string
  description = "VPC id"
}

variable "aws_subnet_cidr_block" {
  type =  list(string)
  description = "cidr block for aws subnet"
  default = []
}

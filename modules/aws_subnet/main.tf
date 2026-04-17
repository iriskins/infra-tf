resource "aws_subnet" "this" {
  for_each = toset(var.aws_subnet_cidr_block)

  vpc_id = var.aws_subnet_vpc_id
  cidr_block = each.value
}

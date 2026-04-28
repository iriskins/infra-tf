resource "aws_instance" "this" {
  for_each = { 
    for instance in var.instances : instance.name => instance 
  }

  ami = each.value.ami
  subnet_id = [
    for sub in module.aws_vpc.VPC.subnets :
    sub.name if sub.name == each.value.subnet_name 
  ][0]
  instance_type = each.value.instance_type
  key_name = each.value.key_name

  tags = {
    Name = each.value.name
  }
}

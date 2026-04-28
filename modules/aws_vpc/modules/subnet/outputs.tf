output "subnets" {
  value = [for subnet in aws_subnet.this : {
    id   = subnet.id
    name = subnet.tags.Name
    cidr = subnet.cidr_block
  }]
  description = "List of subnets with id, name, and cidr"
}

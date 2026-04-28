variable "instances" {
  type = list(object({
    name = string
    ami = string
    instance_type = string
    key_name  = string
    subnet_id = optional(string)
  }))
}

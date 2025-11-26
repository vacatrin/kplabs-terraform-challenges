variable "instance_config" {
  type = map(object({
    instance_type = string
    ami           = string
  }))
  description = "Map of instance configurations where the key is the instance identifier"
  default = {
    instance1 = { instance_type = "t2.micro", ami = "ami-0a6793a25df710b06" }
  }
}


variable "http_ingress_dev" {}
variable "api_ingress_dev" {}
variable "api_ingress_prod" {}
variable "ingress_cidr_ip" {}
variable "egress_cidr_ip" {}

variable "my_region" {
  type = string
  default = "eu-central-1"
}

variable "splunk" {
  default = "8088"
}

// my solution
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0.0"
    }
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "2.55.0"
    }
  }
  required_version = "1.13.3"
}

resource "aws_eip" "kplabs_app_ip" {}

output "kplabs_app_ip" {
  value = aws_eip.kplabs_app_ip.id
}
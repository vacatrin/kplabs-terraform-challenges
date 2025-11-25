terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.my_region
}

resource "aws_security_group" "payment_app" {
  name        = "payment_app"
  description = "Application Security Group"
  depends_on  = [aws_eip.example]

  # Below ingress allows HTTPS from DEV VPC
  ingress {
    description = "ingress allows HTTPS from DEV VPC"
    from_port   = var.http_ingress_dev
    to_port     = var.http_ingress_dev
    protocol    = "tcp"
    cidr_blocks = [var.ingress_cidr_ip]
  }

  # Below ingress allows APIs access from DEV VPC

  ingress {
    description = "ingress allows APIs access from DEV VPC"
    from_port   = var.api_ingress_dev
    to_port     = var.api_ingress_dev
    protocol    = "tcp"
    cidr_blocks = [var.ingress_cidr_ip]
  }

  # Below ingress allows APIs access from Prod App Public IP.

  ingress {
    description = "ingress allows APIs access from Prod App Public IP."
    from_port   = var.api_ingress_prod
    to_port     = var.api_ingress_prod
    protocol    = "tcp"
    cidr_blocks = ["${aws_eip.example.public_ip}/32"]
  }

  egress {
    description = "allow splunk"
    from_port   = var.splunk
    to_port     = var.splunk
    protocol    = "tcp"
    cidr_blocks = [var.egress_cidr_ip]
  }

  tags = {
    Name = "payments-app"
    Team = "Payments Team"
    Env = "PROD"
  }
}

resource "aws_eip" "example" {
  domain = "vpc"

  tags = {
    Name = "payments-app"
    Team = "Payments Team"
    Env = "PROD"
  }
}
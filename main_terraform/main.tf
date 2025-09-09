# AWS Provider
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

# Region
provider "aws" {
  region = "us-west-1"
}

# Data of AMI to use
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners = ["amazon"]

  filter {
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Resource: EC2 Instance
resource "aws_instance" "web_ec2" {
  ami = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  tags = {
    name = "WebServer-${var.enviroment}"
    Environment = var.enviroment
  }
}
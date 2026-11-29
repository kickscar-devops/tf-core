locals {
  namespace = var.namespace

  vpc = {
    name = "main"

    cidr_block           = "192.168.0.0/16"
    enable_dns_support   = true
    enable_dns_hostnames = true
  }

  subnet = {
    name = "public-a"

    cidr_block              = "192.168.56.0/24"
    availability_zone       = "ap-northeast-2a"
    map_public_ip_on_launch = true
  }  
}
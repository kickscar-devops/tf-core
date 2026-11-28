output "instance_type" {
  value = var.env
}

output "port" {
  value = var.port
}

output "public_ip_address" {
  value = var.public_ip_address
}

output "cidr_blocks" {
  value = var.subnets_cidrs
}

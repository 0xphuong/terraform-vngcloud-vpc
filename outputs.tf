output "vpc_id" {
  description = "The ID of the VPC (network)"
  value       = vngcloud_vserver_network.this.id
}

output "vpc_zone_id" {
  description = "The zone ID of the VPC"
  value       = vngcloud_vserver_network.this.zone_id
}

output "vpc_name" {
  description = "The name of the VPC"
  value       = vngcloud_vserver_network.this.name
}

output "vpc_cidr" {
  description = "The CIDR block of the VPC"
  value       = vngcloud_vserver_network.this.cidr
}

output "subnet_ids" {
  description = "Map of subnet name => subnet ID"
  value       = { for k, s in vngcloud_vserver_subnet.this : k => s.id }
}

output "subnet_cidrs" {
  description = "Map of subnet name => subnet CIDR"
  value       = { for k, s in vngcloud_vserver_subnet.this : k => s.cidr }
}

output "vpc_id" {
  description = "VPC resource identifier."
  value       = aws_vpc.this.id
}

output "subnet_ids" {
  description = "Stable tier/AZ slot keys mapped to subnet identifiers."
  value       = { for key, subnet in aws_subnet.tier : key => subnet.id }
}

output "subnet_cidrs" {
  description = "CIDR addresses of configured subnets."
  value       = { for key, subnet in aws_subnet.tier : key => subnet.cidr_block }
}

output "subnet_azs" {
  description = "Availability zone names by subnet key."
  value       = { for key, subnet in aws_subnet.tier : key => subnet.availability_zone }
}

output "subnet_auto_public_ip" {
  description = "Automatic public IPv4 assignment setting for each subnet."
  value       = { for key, subnet in aws_subnet.tier : key => subnet.map_public_ip_on_launch }
}

output "route_table_ids" {
  description = "Route table IDs by tier."
  value       = { for key, rt in aws_route_table.tier : key => rt.id }
}

output "security_group_ids" {
  description = "Future tier security group identifiers."
  value       = { for key, sg in aws_security_group.tier : key => sg.id }
}

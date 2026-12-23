output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "vpc_cidr" {
  description = "VPC CIDR"
  value       = aws_vpc.main.cidr_block
}

output "internet_gateway_id" {
  value = module.internet_gateway.internet_gateway_id
}

output "public_subnet_id" {
  value = module.public_subnet.public_subnet_id
}

output "private_subnet_id" {
  value = module.private_subnet.private_subnet_id
}

output "nat_gateway_id" {
  value = module.nat_gateway.nat_gateway_id
}

output "nat_public_ip" {
  value = module.nat_gateway.nat_public_ip
}

output "public_route_table_id" {
  value = module.public_route_table.public_route_table_id
}

output "private_route_table_id" {
  value = module.private_route_table.private_route_table_id
}

output "security_group_id" {
  value = module.security_group.security_group_id
}

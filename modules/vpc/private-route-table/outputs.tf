output "private_route_table_id" {
  description = "Private Route Table ID"
  value       = aws_route_table.private.id
}

output "private_route_table_association_id" {
  description = "Private Route Table Association ID"
  value       = aws_route_table_association.private.id
}

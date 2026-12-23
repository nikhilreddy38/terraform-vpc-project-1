output "public_route_table_id" {
  description = "Public Route Table ID"
  value       = aws_route_table.public.id
}

output "public_route_table_association_id" {
  description = "Public Route Table Association ID"
  value       = aws_route_table_association.public.id
}

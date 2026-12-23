output "private_subnet_id" {
  description = "Private subnet ID"
  value       = aws_subnet.private.id
}

output "private_subnet_cidr" {
  description = "Private subnet CIDR"
  value       = aws_subnet.private.cidr_block
}

output "private_subnet_arn" {
  description = "Private subnet ARN"
  value       = aws_subnet.private.arn
}

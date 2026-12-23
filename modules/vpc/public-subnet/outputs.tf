output "public_subnet_id" {
  description = "Public subnet ID"
  value       = aws_subnet.public.id
}

output "public_subnet_cidr" {
  description = "Public subnet CIDR"
  value       = aws_subnet.public.cidr_block
}

output "public_subnet_arn" {
  description = "Public subnet ARN"
  value       = aws_subnet.public.arn
}

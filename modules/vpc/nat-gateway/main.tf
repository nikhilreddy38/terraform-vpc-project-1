# Create Elastic IP

resource "aws_eip" "nat" {

  domain = "vpc"

  tags = merge(var.tags, {
    Name = "${var.nat_name}-eip"
  })
}

# Create NAT Gateway

resource "aws_nat_gateway" "main" {

  allocation_id = aws_eip.nat.id

  subnet_id = var.public_subnet_id

  tags = merge(var.tags, {
    Name = var.nat_name
  })

  depends_on = [aws_eip.nat]
}

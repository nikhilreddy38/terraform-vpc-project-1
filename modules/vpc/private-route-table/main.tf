# Create Private Route Table

resource "aws_route_table" "private" {

  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = var.route_table_name
    Type = "Private"
  })
}

# Route private traffic through NAT Gateway

resource "aws_route" "private_nat" {

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_id
}

# Associate Private Subnet

resource "aws_route_table_association" "private" {

  subnet_id      = var.private_subnet_id
  route_table_id = aws_route_table.private.id
}

# Create Public Route Table

resource "aws_route_table" "public" {

  vpc_id = var.vpc_id

  tags = merge(var.tags, {
    Name = var.route_table_name
    Type = "Public"
  })
}

# Create Internet Route

resource "aws_route" "public_internet" {

  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.internet_gateway_id
}

# Associate Public Subnet

resource "aws_route_table_association" "public" {

  subnet_id      = var.public_subnet_id
  route_table_id = aws_route_table.public.id
}

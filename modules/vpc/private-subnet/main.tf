# Create Private Subnet

resource "aws_subnet" "private" {

  vpc_id = var.vpc_id

  cidr_block = var.private_subnet_cidr

  availability_zone = var.availability_zone

  map_public_ip_on_launch = false

  tags = merge(var.tags, {
    Name = var.subnet_name
    Type = "Private"
  })
}

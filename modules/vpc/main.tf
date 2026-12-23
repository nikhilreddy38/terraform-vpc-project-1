# 1. Create VPC

resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.tags, {
    Name = var.vpc_name
  })
}

# 2. Internet Gateway

module "internet_gateway" {
  source = "./internet-gateway"

  vpc_id   = aws_vpc.main.id
  igw_name = "${var.vpc_name}-igw"
  tags     = var.tags
}

# 3. Public Subnet

module "public_subnet" {
  source = "./public-subnet"

  vpc_id                  = aws_vpc.main.id
  public_subnet_cidr      = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  subnet_name             = "${var.vpc_name}-public-subnet"
  map_public_ip_on_launch = true
  tags                    = var.tags
}

# 4. Private Subnet

module "private_subnet" {
  source = "./private-subnet"

  vpc_id              = aws_vpc.main.id
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
  subnet_name         = "${var.vpc_name}-private-subnet"
  tags                = var.tags
}

# 5. NAT Gateway and Elastic IP

module "nat_gateway" {
  source = "./nat-gateway"

  public_subnet_id = module.public_subnet.public_subnet_id
  nat_name         = "${var.vpc_name}-nat"
  tags             = var.tags

  depends_on = [module.public_route_table]
}

# 6. Public Route Table

module "public_route_table" {
  source = "./public-route-table"

  vpc_id              = aws_vpc.main.id
  internet_gateway_id = module.internet_gateway.internet_gateway_id
  public_subnet_id    = module.public_subnet.public_subnet_id
  route_table_name    = "${var.vpc_name}-public-rt"
  tags                = var.tags
}

# 7. Private Route Table

module "private_route_table" {
  source = "./private-route-table"

  vpc_id            = aws_vpc.main.id
  nat_gateway_id    = module.nat_gateway.nat_gateway_id
  private_subnet_id = module.private_subnet.private_subnet_id
  route_table_name  = "${var.vpc_name}-private-rt"
  tags              = var.tags
}

# 8. Security Group

module "security_group" {
  source = "./security-group"

  vpc_id                     = aws_vpc.main.id
  security_group_name        = "${var.vpc_name}-sg"
  security_group_description = "Security group for ${var.vpc_name}"

  ingress_rules = var.ingress_rules
  egress_rules  = var.egress_rules

  tags = var.tags
}

module "vpc" {

  source = "../../modules/vpc"

  vpc_name = var.vpc_name

  vpc_cidr = var.vpc_cidr

  public_subnet_cidr = var.public_subnet_cidr

  private_subnet_cidr = var.private_subnet_cidr

  availability_zone = var.availability_zone

  ingress_rules = var.ingress_rules

  egress_rules = var.egress_rules

  tags = {
    Environment = "Production"
    Project     = "Terraform-VPC"
    ManagedBy   = "Terraform"
  }
}

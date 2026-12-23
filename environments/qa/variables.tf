variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "vpc_name" {
  description = "QA VPC name"
  type        = string
}

variable "vpc_cidr" {
  description = "QA VPC CIDR"
  type        = string
}

variable "public_subnet_cidr" {
  description = "QA public subnet CIDR"
  type        = string
}

variable "private_subnet_cidr" {
  description = "QA private subnet CIDR"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
}

variable "ingress_rules" {
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "egress_rules" {
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

# Create Security Group

resource "aws_security_group" "main" {
  name        = var.security_group_name
  description = var.security_group_description
  vpc_id      = var.vpc_id

  # Disable default outbound rule
  egress = []

  tags = merge(var.tags, {
    Name = var.security_group_name
  })
}

# Inbound Rules - Supports Multiple CIDR Blocks

locals {
  ingress_rules = {
    for item in flatten([
      for rule_index, rule in var.ingress_rules : [
        for cidr_index, cidr in rule.cidr_blocks : {
          key         = "${rule_index}-${cidr_index}"
          description = rule.description
          from_port   = rule.from_port
          to_port     = rule.to_port
          protocol    = rule.protocol
          cidr        = cidr
        }
      ]
    ]) : item.key => item
  }

  egress_rules = {
    for item in flatten([
      for rule_index, rule in var.egress_rules : [
        for cidr_index, cidr in rule.cidr_blocks : {
          key         = "${rule_index}-${cidr_index}"
          description = rule.description
          from_port   = rule.from_port
          to_port     = rule.to_port
          protocol    = rule.protocol
          cidr        = cidr
        }
      ]
    ]) : item.key => item
  }
}

# Create Inbound Rules

resource "aws_vpc_security_group_ingress_rule" "ingress" {
  for_each = local.ingress_rules

  security_group_id = aws_security_group.main.id

  description = each.value.description
  from_port   = each.value.from_port
  to_port     = each.value.to_port
  ip_protocol = each.value.protocol
  cidr_ipv4   = each.value.cidr
}

# Create Outbound Rules

resource "aws_vpc_security_group_egress_rule" "egress" {
  for_each = local.egress_rules

  security_group_id = aws_security_group.main.id

  description = each.value.description
  from_port   = each.value.from_port
  to_port     = each.value.to_port
  ip_protocol = each.value.protocol
  cidr_ipv4   = each.value.cidr
}


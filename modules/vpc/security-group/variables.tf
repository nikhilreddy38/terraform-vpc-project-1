variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "security_group_name" {
  description = "Security Group name"
  type        = string
}

variable "security_group_description" {
  description = "Security Group description"
  type        = string
  default     = "Managed by Terraform"
}

variable "ingress_rules" {
  description = "Inbound security group rules"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}

variable "egress_rules" {
  description = "Outbound security group rules"
  type = list(object({
    description = string
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
  default = []
}

variable "tags" {
  description = "Common resource tags"
  type        = map(string)
  default     = {}
}

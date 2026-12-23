locals {
  tier_offsets = {
    public = 0
    app    = 10
    data   = 20
  }
  subnets = merge([
    for tier, offset in local.tier_offsets : {
      for index, az in var.availability_zones : "${tier}-${index + 1}" => {
        tier = tier
        az   = az
        cidr = cidrsubnet(var.vpc_cidr, 8, offset + index)
      }
    }
  ]...)
}

resource "aws_vpc" "this" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags                 = merge(var.tags, { Name = "${var.name_prefix}-vpc" })
}

resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id
  tags   = merge(var.tags, { Name = "${var.name_prefix}-igw" })
}

resource "aws_subnet" "tier" {
  for_each                = local.subnets
  vpc_id                  = aws_vpc.this.id
  cidr_block              = each.value.cidr
  availability_zone       = each.value.az
  map_public_ip_on_launch = false
  tags                    = merge(var.tags, { Name = "${var.name_prefix}-${each.key}", Tier = each.value.tier })
}

resource "aws_route_table" "tier" {
  for_each = local.tier_offsets
  vpc_id   = aws_vpc.this.id
  tags     = merge(var.tags, { Name = "${var.name_prefix}-rt-${each.key}" })
}

# All route tables receive the AWS-managed local VPC route.
# No NAT, endpoint, transit gateway or other external route in this baseline.
resource "aws_route" "public_internet" {
  route_table_id         = aws_route_table.tier["public"].id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.this.id
}

resource "aws_route_table_association" "tier" {
  for_each       = local.subnets
  subnet_id      = aws_subnet.tier[each.key].id
  route_table_id = aws_route_table.tier[each.value.tier].id
}

# Adopt the default security group with no ingress or egress rules.
resource "aws_default_security_group" "locked" {
  vpc_id = aws_vpc.this.id
  tags   = merge(var.tags, { Name = "${var.name_prefix}-default-deny" })
}

# These groups have no attached workloads in this case.
# AWS provider removes the initial all-egress rule on creation.
resource "aws_security_group" "tier" {
  for_each    = local.tier_offsets
  name        = "${var.name_prefix}-sg-${each.key}"
  description = "Future ${each.key} tier attachment; standalone rules only"
  vpc_id      = aws_vpc.this.id
  tags        = merge(var.tags, { Name = "${var.name_prefix}-sg-${each.key}" })
}

resource "aws_vpc_security_group_ingress_rule" "supplier_https" {
  security_group_id = aws_security_group.tier["public"].id
  cidr_ipv4         = var.supplier_cidr
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  description       = "Illustrative approved supplier HTTPS source"
  tags              = var.tags
}

resource "aws_vpc_security_group_egress_rule" "entry_to_app" {
  security_group_id            = aws_security_group.tier["public"].id
  referenced_security_group_id = aws_security_group.tier["app"].id
  ip_protocol                  = "tcp"
  from_port                    = 8443
  to_port                      = 8443
  tags                         = var.tags
}

resource "aws_vpc_security_group_ingress_rule" "app_from_entry" {
  security_group_id            = aws_security_group.tier["app"].id
  referenced_security_group_id = aws_security_group.tier["public"].id
  ip_protocol                  = "tcp"
  from_port                    = 8443
  to_port                      = 8443
  tags                         = var.tags
}

resource "aws_vpc_security_group_egress_rule" "app_to_data" {
  security_group_id            = aws_security_group.tier["app"].id
  referenced_security_group_id = aws_security_group.tier["data"].id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
  tags                         = var.tags
}

resource "aws_vpc_security_group_ingress_rule" "data_from_app" {
  security_group_id            = aws_security_group.tier["data"].id
  referenced_security_group_id = aws_security_group.tier["app"].id
  ip_protocol                  = "tcp"
  from_port                    = 5432
  to_port                      = 5432
  tags                         = var.tags
}

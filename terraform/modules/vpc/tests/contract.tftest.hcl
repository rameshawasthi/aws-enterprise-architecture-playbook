mock_provider "aws" {}

variables {
  name_prefix        = "aep-test-network-tky"
  vpc_cidr           = "10.60.0.0/16"
  availability_zones = ["ap-northeast-1a", "ap-northeast-1c"]
  supplier_cidr      = "203.0.113.0/24"
  tags = {
    Project            = "playbook"
    Environment        = "sandbox"
    Owner              = "platform"
    CostCenter         = "training"
    ManagedBy          = "Terraform"
    CaseID             = "D1-001"
    DataClassification = "Fictional"
    Expiry             = "not-deployed"
  }
}

run "baseline_controls" {
  command = plan

  assert {
    condition     = length(aws_route_table_association.tier) == 6 && length(aws_route_table.tier) == 3
    error_message = "All six subnets must have explicit tier route table associations."
  }

  assert {
    condition     = aws_route.public_internet.destination_cidr_block == "0.0.0.0/0"
    error_message = "Public IPv4 route must target the internet gateway."
  }

  assert {
    condition     = aws_vpc_security_group_ingress_rule.supplier_https.from_port == 443 && aws_vpc_security_group_ingress_rule.supplier_https.cidr_ipv4 == "203.0.113.0/24"
    error_message = "The entry source and protocol must remain narrowly scoped."
  }

  assert {
    condition     = aws_vpc_security_group_ingress_rule.app_from_entry.from_port == 8443 && aws_vpc_security_group_ingress_rule.data_from_app.from_port == 5432
    error_message = "Tier ingress must use the specified application and database ports."
  }
}

run "reject_duplicate_az" {
  command = plan
  variables {
    availability_zones = ["ap-northeast-1a", "ap-northeast-1a"]
  }
  expect_failures = [var.availability_zones]
}

run "reject_invalid_cidr" {
  command = plan
  variables {
    vpc_cidr = "10.60.0.0/15"
  }
  expect_failures = [var.vpc_cidr]
}

run "reject_unrestricted_supplier_range" {
  command = plan
  variables {
    supplier_cidr = "0.0.0.0/0"
  }
  expect_failures = [var.supplier_cidr]
}

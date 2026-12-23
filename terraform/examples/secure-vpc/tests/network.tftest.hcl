mock_provider "aws" {}

variables {
  expected_account_id = "111122223333"
}

run "six_subnets_and_no_auto_public_ips" {
  command = plan

  assert {
    condition = module.vpc.subnet_cidrs == tomap({
      public-1 = "10.60.0.0/24"
      public-2 = "10.60.1.0/24"
      app-1    = "10.60.10.0/24"
      app-2    = "10.60.11.0/24"
      data-1   = "10.60.20.0/24"
      data-2   = "10.60.21.0/24"
    })
    error_message = "CIDR allocation does not match the approved design."
  }

  assert {
    condition     = length(distinct(values(module.vpc.subnet_azs))) == 2 && length(module.vpc.subnet_azs) == 6
    error_message = "Require six subnets in two distinct AZs."
  }

  assert {
    condition     = alltrue([for setting in values(module.vpc.subnet_auto_public_ip) : !setting])
    error_message = "Automatic public IPv4 assignment must remain disabled."
  }

  assert {
    condition     = length(module.vpc.route_table_ids) == 3 && length(module.vpc.security_group_ids) == 3
    error_message = "Each tier requires a route table and security group."
  }
}

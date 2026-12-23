"""Independent offline reference checks; not an HCL parser or Terraform test."""
from pathlib import Path
import ipaddress
import re
import itertools

root = Path(__file__).resolve().parents[1]
module = root / "terraform/modules/vpc"
example = root / "terraform/examples/secure-vpc"
source = (module / "main.tf").read_text()
example_hcl = (example / "main.tf").read_text()
cidr = re.search(r'vpc_cidr\s*=\s*"([^"]+)"', example_hcl).group(1)
network = ipaddress.ip_network(cidr)
offsets = {key: int(value) for key, value in re.findall(r"^\s*(public|app|data)\s*=\s*(\d+)\s*$", source, re.M)}
assert offsets == {"public": 0, "app": 10, "data": 20}
subnets = list(network.subnets(new_prefix=24))
actual = {f"{tier}-{index + 1}": subnets[offset + index]
          for tier, offset in offsets.items() for index in range(2)}
expected = {
    "public-1": "10.60.0.0/24", "public-2": "10.60.1.0/24",
    "app-1": "10.60.10.0/24", "app-2": "10.60.11.0/24",
    "data-1": "10.60.20.0/24", "data-2": "10.60.21.0/24",
}
assert {k: str(v) for k, v in actual.items()} == expected
assert all(n.subnet_of(network) for n in actual.values())
assert not any(a.overlaps(b) for a, b in itertools.combinations(actual.values(), 2))
assert sum(n.num_addresses - 5 for n in actual.values()) == 1506
assert 'map_public_ip_on_launch = false' in source
assert len(re.findall(r'^resource "aws_route" ', source, re.M)) == 1
assert 'route_table_id         = aws_route_table.tier["public"].id' in source
assert 'destination_cidr_block = "0.0.0.0/0"' in source
assert 'gateway_id             = aws_internet_gateway.this.id' in source
assert 'resource "aws_route_table_association" "tier"' in source
assert 'route_table_id = aws_route_table.tier[each.value.tier].id' in source
allowed = {"aws_vpc", "aws_internet_gateway", "aws_subnet", "aws_route_table",
           "aws_route", "aws_route_table_association", "aws_default_security_group",
           "aws_security_group", "aws_vpc_security_group_ingress_rule",
           "aws_vpc_security_group_egress_rule"}
assert set(re.findall(r'^resource "([^"]+)"', source, re.M)) == allowed
assert len(re.findall(r'^resource "aws_vpc_security_group_ingress_rule" ', source, re.M)) == 3
assert len(re.findall(r'^resource "aws_vpc_security_group_egress_rule" ', source, re.M)) == 2
assert 'cidr_ipv4         = var.supplier_cidr' in source
assert not re.search(r'cidr_ipv4\s*=\s*"0\.0\.0\.0/0"', source)
assert 'allowed_account_ids = [var.expected_account_id]' in example_hcl
assert not re.search(r'^\s*backend\s+"|^data\s+"|^\s*(access_key|secret_key)\s*=', example_hcl, re.M)
for path in [*module.glob("tests/*.tftest.hcl"), *example.glob("tests/*.tftest.hcl")]:
    content = path.read_text()
    assert 'mock_provider "aws" {}' in content
    assert len(re.findall(r'^run\s+"', content, re.M)) == len(re.findall(r'command\s*=\s*plan', content))
    assert not re.search(r'command\s*=\s*apply', content)
print("PASS: independent reference CIDR calculation, 1,506 usable addresses across six subnets.")
print("PASS: expected text-level resource allowlist, route/SG structure, offline mock-plan definitions.")
print("LIMIT: not Terraform HCL/schema validation, not mock test execution, not AWS verification.")

terraform {
  required_version = ">= 1.7, < 2.0"
}

variable "example_cidr" {
  description = "Fictional network range for offline CIDR practice."
  type        = string
  default     = "10.60.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.example_cidr))
    error_message = "Provide a valid IPv4 CIDR."
  }
}

locals {
  roles = {
    public = 0
    app    = 10
    data   = 20
  }
  subnet_cidrs = {
    for role, number in local.roles : role => cidrsubnet(var.example_cidr, 8, number)
  }
}

output "subnet_cidrs" {
  description = "Three illustrative /24 outputs for the default /16."
  value       = local.subnet_cidrs
}

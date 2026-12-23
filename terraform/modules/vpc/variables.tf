variable "name_prefix" {
  description = "Non-sensitive name prefix for the network."
  type        = string
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,48}$", var.name_prefix))
    error_message = "Use a lowercase name prefix of 3 to 49 characters."
  }
}

variable "vpc_cidr" {
  description = "Canonical private IPv4 /16 used by the six-subnet allocation contract."
  type        = string
  validation {
    condition = try(
      cidrnetmask(var.vpc_cidr) == "255.255.0.0" &&
      cidrsubnet(var.vpc_cidr, 0, 0) == var.vpc_cidr &&
      (startswith(var.vpc_cidr, "10.") || startswith(var.vpc_cidr, "192.168.") ||
      contains([for n in range(16, 32) : "172.${n}.0.0/16"], var.vpc_cidr)),
      false
    )
    error_message = "Provide a canonical RFC1918 IPv4 /16."
  }
}

variable "availability_zones" {
  description = "Two distinct AZ names, verified in the target account before live planning."
  type        = list(string)
  validation {
    condition     = length(var.availability_zones) == 2 && length(distinct(var.availability_zones)) == 2 && alltrue([for az in var.availability_zones : length(trimspace(az)) > 0])
    error_message = "Specify two distinct nonempty AZ names."
  }
}

variable "tags" {
  description = "Non-sensitive enterprise tags."
  type        = map(string)
  validation {
    condition     = alltrue([for key in ["Project", "Environment", "Owner", "CostCenter", "ManagedBy", "CaseID", "DataClassification", "Expiry"] : try(length(trimspace(var.tags[key])) > 0, false)]) && lookup(var.tags, "ManagedBy", "") == "Terraform"
    error_message = "All standard tags are required; ManagedBy must be Terraform."
  }
}

variable "supplier_cidr" {
  description = "Approved supplier IPv4 CIDR; illustrative TEST-NET-3 range in the example. No public-wide access."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.supplier_cidr)) && try(tonumber(split("/", var.supplier_cidr)[1]) >= 24, false)
    error_message = "Provide an IPv4 CIDR /24 or narrower; review the source before deployment."
  }
}

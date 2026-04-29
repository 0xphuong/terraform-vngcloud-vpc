variable "project_id" {
  description = "VNG Cloud project ID"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string

  validation {
    condition     = length(var.vpc_name) >= 3 && length(var.vpc_name) <= 50
    error_message = "vpc_name must be between 3 and 50 characters."
  }
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC (e.g. 10.0.0.0/16)"
  type        = string

  validation {
    condition     = can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "zone_id" {
  description = "Zone ID for the VPC and subnets (e.g. HCM03-1A). Uses provider default if not set."
  type        = string
  default     = null
}

variable "route_table_default_id" {
  description = "ID of the default route table to associate with the VPC."
  type        = string
  default     = null
}

variable "subnets" {
  description = "Map of subnets to create. Key is a logical name, value contains subnet attributes."
  type = map(object({
    name                      = string
    cidr                      = string
    zone_id                   = optional(string)
    interface_acl_policy_uuid = optional(string)
    route_table_uuid          = optional(string)
  }))
  default = {}

  validation {
    condition     = alltrue([for k, v in var.subnets : can(cidrhost(v.cidr, 0))])
    error_message = "Each subnet cidr must be a valid IPv4 CIDR block."
  }
}

variable "tags" {
  description = "Additional tags to apply to all resources (currently reserved for future use)"
  type        = map(string)
  default     = {}
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region for resources"
  default     = "westeurope"
}

variable "office_ip_range" {
  type        = string
  description = "IP range for office access (CIDR notation)"
  validation {
    condition     = can(cidrhost(var.office_ip_range, 0))
    error_message = "The office_ip_range must be a valid CIDR notation (e.g., 203.0.113.0/24)."
  }
}
variable "aws_region" {
  description = "AWS region for the TaskList environment."
  type        = string
  default     = "eu-central-1"
}

variable "client_cidr" {
  description = "Current public IPv4 address in CIDR notation, restricted to /32."
  type        = string

  validation {
    condition     = can(cidrhost(var.client_cidr, 0)) && can(regex("/32$", var.client_cidr))
    error_message = "client_cidr must be a valid IPv4 address with a /32 prefix."
  }
}

variable "ssh_public_key_path" {
  description = "Path to the public half of the SSH key pair, relative to this directory."
  type        = string
  default     = ".ssh/tasklist-ec2.pub"
}

variable "app_version" {
  description = "Semantic version of the frontend and backend images to deploy."
  type        = string
  default     = "1.0.1"

  validation {
    condition     = can(regex("^[0-9]+\\.[0-9]+\\.[0-9]+$", var.app_version))
    error_message = "app_version must use semantic version format, for example 1.0.1."
  }
}

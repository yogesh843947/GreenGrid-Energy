# AWS Region
variable "aws_region" {
  description = "AWS region for GreenGrid infrastructure"
  type        = string
  default     = "ap-south-1"
}

# Availability Zone
variable "availability_zone" {
  description = "Availability zone for the subnet"
  type        = string
  default     = "ap-south-1a"
}

# EC2 Instance Type
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# Amazon Machine Image
variable "ami_id" {
  description = "Approved Linux AMI ID for the selected region"
  type        = string
}

# Administrator Access
variable "admin_cidr" {
  description = "Approved administrator IP address in CIDR notation"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_cidr, 0)) && endswith(var.admin_cidr, "/32")
    error_message = "Administrator access must use an approved single IPv4 address (/32)."
  }
}

# Application Access
variable "app_access_cidr" {
  description = "Approved network allowed to access GreenGrid"
  type        = string

  validation {
    condition     = can(cidrhost(var.app_access_cidr, 0))
    error_message = "Enter a valid CIDR block."
  }
}

# IAM Instance Profile
variable "instance_profile_name" {
  description = "Existing administrator-approved IAM instance profile"
  type        = string
}

# Common Resource Tags
variable "common_tags" {
  description = "Tags applied to GreenGrid resources"
  type        = map(string)

  default = {
    Project     = "GreenGrid-Energy"
    Team        = "GreenGrid"
    Environment = "Training"
    ManagedBy   = "Terraform"
  }
}

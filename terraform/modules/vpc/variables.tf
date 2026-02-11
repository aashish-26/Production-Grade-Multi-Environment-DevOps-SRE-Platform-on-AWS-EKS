variable "name" {
  type        = string
  description = "Name prefix for resources"
  default     = "project-vpc"
}

variable "cidr" {
  type        = string
  description = "VPC CIDR block"
  default     = "10.0.0.0/16"
}

variable "azs" {
  type        = list(string)
  description = "Availability zones to create subnets in (ordered)"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs for public subnets, length must equal length of `azs`"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDRs for private subnets, length must equal length of `azs`"
}

variable "enable_nat" {
  type        = bool
  description = "Whether to create a NAT gateway for private subnets"
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply"
  default     = {}
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
}

variable "cluster_version" {
  type        = string
  description = "Kubernetes version for EKS"
  default     = "1.28"
}

variable "vpc_id" {
  type        = string
  description = "VPC id where cluster will be deployed"
}

variable "subnet_ids" {
  type        = list(string)
  description = "List of subnet ids (private) for node groups and cluster"
}

variable "node_groups" {
  type        = map(any)
  description = "Map of managed node groups (see module docs)."
  default     = {}
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to EKS resources"
  default     = {}
}

EKS module wrapper

This module wraps `terraform-aws-modules/eks/aws` and forwards a minimal set of inputs.

Inputs

- `cluster_name` - cluster name
- `cluster_version` - kubernetes version
- `vpc_id` - VPC id
- `subnet_ids` - list of subnet IDs (private subnets recommended)
- `node_groups` - map of managed node groups (see upstream module docs for the shape)
- `tags` - map of tags

Notes

- The module enables IRSA (`enable_irsa = true`) so service accounts can get AWS permissions via IAM roles.
- Node groups are passed through to the upstream module; check https://github.com/terraform-aws-modules/terraform-aws-eks for the exact node group schema supported by the version installed after `terraform init`.

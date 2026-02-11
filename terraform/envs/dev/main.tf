module "vpc" {
  source = "../../modules/vpc"

  name                   = "dev-vpc"
  cidr                   = var.vpc_cidr
  azs                    = var.azs
  public_subnet_cidrs    = var.public_subnet_cidrs
  private_subnet_cidrs   = var.private_subnet_cidrs
  enable_nat             = true
  tags                   = { Environment = "dev" }
}

# EKS cluster (minimal)
module "eks" {
  source = "../../modules/eks"

  cluster_name    = "dev-eks"
  cluster_version = var.cluster_version

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnet_ids

  node_groups = {
    system = {
      desired_capacity = 1
      min_capacity     = 1
      max_capacity     = 2
      instance_types   = ["t3.small"]
      asg_desired_capacity = 1
      capacity_type = "ON_DEMAND"
    }
    spot = {
      desired_capacity = 0
      min_capacity     = 0
      max_capacity     = 2
      instance_types   = ["t3.small","t3.medium"]
      capacity_type    = "SPOT"
      asg_desired_capacity = 0
    }
  }

  tags = { Environment = "dev" }
}

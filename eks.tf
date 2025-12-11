module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  # Cluster Info
  cluster_name    = local.name
  cluster_version = "1.33"

  # Endpoint Access
  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = false

  # Network config
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  # Control plane subnets
  control_plane_subnet_ids = module.vpc.intra_subnets

  # EKS Addons with correct names
  addons = {
    vpc-cni = {
      most_recent = true
    }
    kube-proxy = {
      most_recent = true
    }
    coredns = {
      most_recent = true
    }
  }

  # Managed Node Groups
  eks_managed_node_groups = {
    default = {
      instance_types = ["t2.medium"]
      min_size       = 2
      max_size       = 4
      desired_size   = 2
      capacity_type  = "SPOT"

      attach_cluster_primary_security_group = true
    }
  }

  tags = {
    Environment = local.env
    Terraform   = "true"
  }
}


terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# VPC Module
module "vpc" {
  source = "../../module/vpc"

  vpc_cidr = var.vpc_cidr
}

# EKS Module
module "eks" {
  source = "../../module/eks"

  cluster_name = var.cluster_name
  vpc_id       = module.vpc.vpc_id        
  subnet_ids   = module.vpc.subnet_ids
}
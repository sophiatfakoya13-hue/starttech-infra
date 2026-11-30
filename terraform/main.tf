terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket = "starttech-terraform-state-sophiatfakoya13-2026"
    key    = "starttech/terraform.tfstate"
    region = "eu-west-1"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "networking" {
  source = "./modules/networking"

  project_name         = var.project_name
  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["eu-west-1a", "eu-west-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
}

module "eks" {
  source = "./modules/eks"

  cluster_name       = "${var.project_name}-cluster"
  cluster_version    = "1.34"
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids

  node_instance_type = "t3.medium"
  node_desired_size  = 2
  node_min_size      = 2
  node_max_size      = 3
}

# Storage Module
module "storage" {
  source = "./modules/storage"

  project_name        = var.project_name
  bucket_name         = var.frontend_bucket_name
  ecr_repository_name = var.ecr_repository_name
}

# Database Module
module "database" {
  source = "./modules/database"

  project_name          = var.project_name
  vpc_id                = module.networking.vpc_id
  private_subnet_ids    = module.networking.private_subnet_ids
  eks_security_group_id = module.eks.worker_security_group_id
}


# CloudFront CDN Module
module "cdn" {
  source = "./modules/cdn"

  project_name                = var.project_name
  frontend_bucket_name        = module.storage.frontend_bucket_name
  frontend_bucket_domain_name = module.storage.frontend_bucket_regional_domain_name
  alb_domain_name             = var.alb_domain_name
}

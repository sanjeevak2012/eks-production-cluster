provider "aws" {
  region = var.region
}

module "vpc" {
  source = "../../modules/vpc"

  env    = var.env
  region = var.region
}
module "eks" {
  source = "../../modules/eks"

  env        = var.env
  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets
}
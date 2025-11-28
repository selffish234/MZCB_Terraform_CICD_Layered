provider "aws" {
  region = "eu-west-1"
}

locals {
  prefix = "joon-prod"
}

module "network" {
  source          = "../../../modules/network"
  prefix          = local.prefix
  vpc_cidr        = "10.2.0.0/16"
  public_subnets  = ["10.2.1.0/24", "10.2.2.0/24"]
  private_subnets = ["10.2.10.0/24", "10.2.11.0/24"]
  azs             = ["eu-west-1a", "eu-west-1c"]
}

# 중요: 여기서 만든 VPC 정보를 밖으로 내보내야(Output), 2-services가 주워갈 수 있습니다.
output "vpc_id" {
  value = module.network.vpc_id
}
output "public_subnets" {
  value = module.network.public_subnet_ids
}
output "private_subnets" {
  value = module.network.private_subnet_ids
}
# Trigger CI/CD
# Trigger CI/CD2

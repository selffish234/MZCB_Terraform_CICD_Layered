provider "aws" {
  region = "eu-west-1"
}

provider "aws" {
  alias  = "virginia"
  region = "us-east-1"
}

# 1-network의 상태 파일을 읽어오는 마법의 코드
data "terraform_remote_state" "network" {
  backend = "s3"
  config = {
    bucket = "joon-layered-tfstate-2025"
    key    = "prod/network/terraform.tfstate"
    region = "eu-west-1"
  }
}

locals {
  prefix             = "joon-prod"
  domain_name        = "www.selffish234.cloud"
  # 읽어온 정보(Outputs)를 로컬 변수에 저장
  vpc_id             = data.terraform_remote_state.network.outputs.vpc_id
  public_subnets     = data.terraform_remote_state.network.outputs.public_subnets
  private_subnets    = data.terraform_remote_state.network.outputs.private_subnets
}

module "app_cluster" {
  source             = "../../../modules/app_cluster"
  prefix             = local.prefix
  vpc_id             = local.vpc_id
  public_subnet_ids  = local.public_subnets
  private_subnet_ids = local.private_subnets
  domain_name        = "selffish234.cloud"
}

module "frontend" {
  source       = "../../../modules/static_site"
  prefix       = local.prefix
  domain_name  = local.domain_name
  root_domain  = "selffish234.cloud"
  providers    = {
    aws.virginia = aws.virginia
  }
}

output "api_endpoint" {
  value = module.app_cluster.api_endpoint
}
output "s3_bucket" {
  value = module.frontend.s3_bucket
}

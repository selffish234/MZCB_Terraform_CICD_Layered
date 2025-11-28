terraform {
  backend "s3" {
    bucket         = "joon-layered-tfstate-2025"
    key            = "prod/services/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "joon-layered-lock-table"
    encrypt        = true
  }
}

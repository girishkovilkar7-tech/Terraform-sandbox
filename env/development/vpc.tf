provider "aws" {
  region = "us-east-1"
}
module "vpc_dev_1" {
  source      = "../../modules/vpc"
  vpc_cidr    = var.vpc_cidr
  vpc_name    = var.vpc_name
  environment = var.environment

}
module "dev_public_subnet" {
  source            = "../../modules/subnet"
  public_cidr_block = var.public_cidr_block
  vpc_id            = module.vpc_dev_1.vpc_id
  vpc_name          = var.vpc_name
}
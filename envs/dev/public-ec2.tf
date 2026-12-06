module "public-servers" {
  source = "../../modules/public-ec2"
  amis   = var.amis
  #region = var.region
  instance_type = var.instance_type
  key_name      = var.key_name
  #iam_instance_profile = var.iam_instance_profile
  public_subnet_id          = module.dev_public_subnet.public_subnet_id
  default_security_group_id = module.vpc_dev_1.default_security_group_id
  vpc_name                  = var.vpc_name
  environment               = var.environment
  aws_region                = var.aws_region
}

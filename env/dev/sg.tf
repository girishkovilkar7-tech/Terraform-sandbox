module "aws_security_group" {
  source = "../../modules/Security-group"
  #name        = "basic-security-group"
  #description = "Basic security group"
  vpc_id = module.vpc_dev_1.vpc_id
  #tags = {
  #    Name = "Basic-Security-Group"
  #  }
  #dynamic "ingress" {
  ingress = var.ingress
}


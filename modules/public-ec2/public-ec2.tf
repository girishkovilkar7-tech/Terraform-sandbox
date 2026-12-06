resource "aws_instance" "public-servers" {
  count                       = var.environment == "Production" ? 3 : 3
  ami                         = lookup(var.amis, var.aws_region)
  instance_type               = var.instance_type
  key_name                    = var.key_name
  #iam_instance_profile = var.iam_instance_profile
  subnet_id                   = var.public_subnet_id[count.index]
  vpc_security_group_ids      = [var.default_security_group_id]
  associate_public_ip_address = true
  tags = {
    Name        = "${var.vpc_name}-Public-Server-${count.index + 1}"
    environment = "${var.environment}"
  }
}
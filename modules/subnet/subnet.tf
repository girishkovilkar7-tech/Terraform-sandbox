resource "aws_subnet" "public_subnet" {
  count = length(var.public_cidr_block)
  vpc_id     = var.vpc_id
  cidr_block = element(var.public_cidr_block, count.index)

  tags = {
    Name = "${var.vpc_name}-public-subnet-${count.index+1}"
  }
}

#resource "aws_subnet" "private_subnet" {
#  count = length(var.private_cidr_block)
#  vpc_id     = aws_vpc.default.id
#  cidr_block = element(var.private_cidr_block, count.index)
#
#  tags = {
#    Name = "${var.vpc_name}-private-subnet-${count.index+1}"
#  }
#}
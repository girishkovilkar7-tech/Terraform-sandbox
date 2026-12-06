private_cidr_block = ["10.0.10.0/24", "10.0.20.0/24", "10.0.30.0/24"]
public_cidr_block  = ["10.0.40.0/24", "10.0.50.0/24", "10.0.60.0/24"]
vpc_cidr           = "10.0.0.0/16"
environment        = "Production"
vpc_name           = "devsecops-modular"
key_name           = "SecOps-key"
amis = {
  us-east-1 = "ami-031e7294c1e3c8a56"
  us-east-2 = "ami-0be898529f509a358"
}
aws_region    = "us-east-1"
instance_type = "t4g.micro"
ingress       = ["22", "443", "80"]
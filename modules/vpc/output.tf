output vpc_name {
  value       = var.vpc_name
}

output vpc_id {
  value = aws_vpc.default.id
}

output environment {
  value       = var.environment
}

output vpc_cidr {
    value = var.vpc_cidr
}

output "default_security_group_id" {
  value       = aws_vpc.default.default_security_group_id
}
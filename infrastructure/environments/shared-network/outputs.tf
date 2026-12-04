output "application_vpc_id" {
  value = module.vpc.vpc_id
}

output "application_vpc_cidr" {
  value = module.vpc.vpc_cidr
}

output "public_subnets" {
  value = module.vpc.public_subnet_ids
}

output "private_app_subnets" {
  value = module.vpc.private_app_subnet_ids
}

output "private_db_subnets" {
  value = module.vpc.private_db_subnet_ids
}

output "nat_gateway_id" {
  value = module.vpc.nat_gateway_id
}
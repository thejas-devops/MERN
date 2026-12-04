output "alb_security_group_id" {
  value = module.security.alb_security_group_id
}

output "bastion_security_group_id" {
  value = module.security.bastion_security_group_id
}

output "rds_security_group_id" {
  value = module.security.rds_security_group_id
}
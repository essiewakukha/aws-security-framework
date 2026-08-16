output "config_history_bucket" {
  value = module.config.config_history_bucket
}

output "sns_topic_arn" {
  description = "Confirm the email subscription before testing alerts"
  value       = module.security_hub.sns_topic_arn
}

output "alb_dns_name" {
  value = module.waf.alb_dns_name
}

output "waf_web_acl_arn" {
  value = module.waf.web_acl_arn
}

output "kms_key_arn" {
  value = module.kms_acm.kms_key_arn
}

output "encrypted_app_data_bucket" {
  value = module.kms_acm.encrypted_app_data_bucket
}

output "acm_certificate_arn" {
  value = module.kms_acm.acm_certificate_arn
}

output "acm_certificate_validation_status" {
  value = module.kms_acm.acm_certificate_validation_status
}
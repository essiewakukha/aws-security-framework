output "kms_key_arn" {
  value = aws_kms_key.app_data_key.arn
}

output "encrypted_app_data_bucket" {
  value = aws_s3_bucket.app_data.bucket
}

output "acm_certificate_arn" {
  value = aws_acm_certificate.app.arn
}

output "acm_certificate_validation_status" {
  description = "If this shows the fallback message, validate manually in ACM console or supply route53_zone_id"
  value       = try(aws_acm_certificate_validation.app[0].certificate_arn, "not auto-validated - see README")
}
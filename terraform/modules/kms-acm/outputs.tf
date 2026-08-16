output "kms_key_arn" {
  value = aws_kms_key.app_data_key.arn
}

output "encrypted_app_data_bucket" {
  value = aws_s3_bucket.app_data.bucket
}

output "acm_certificate_arn" {
  value = aws_acm_certificate.app.arn
}
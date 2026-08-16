output "config_history_bucket" {
  value = aws_s3_bucket.config_history.bucket
}

output "config_rule_name" {
  value = aws_config_config_rule.s3_encryption.name
}
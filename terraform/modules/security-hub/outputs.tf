output "sns_topic_arn" {
  value = aws_sns_topic.critical_security_alerts.arn
}
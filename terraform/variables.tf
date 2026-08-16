variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Prefix used on resource names/tags"
  type        = string
  default     = "self-healing-sec"
}

variable "notification_email" {
  description = "Email address subscribed to the CriticalSecurityAlerts SNS topic"
  type        = string
}

variable "domain_name" {
  description = "Common Name (CN) for the self-signed ACM certificate. Doesn't need to be a domain you own — it's just a label. Swap this module for a DNS-validated public cert once you have a real domain."
  type        = string
  default     = "app.self-healing-sec.local"
}

variable "key_pair_name" {
  description = "Optional EC2 key pair name for SSH access to the sample instance"
  type        = string
  default     = null
}

variable "waf_rate_limit" {
  description = "Requests per 5-minute window per IP before WAF blocks"
  type        = number
  default     = 100
}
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
  description = "Domain to request an ACM certificate for, e.g. app.example.com"
  type        = string
}

variable "route53_zone_id" {
  description = "Hosted zone ID for DNS validation of the ACM cert. Leave null to skip auto-validation and validate manually."
  type        = string
  default     = null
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
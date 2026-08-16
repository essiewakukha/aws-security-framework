variable "project_name" {
  type = string
}

variable "domain_name" {
  description = "Common Name (CN) on the self-signed certificate. Doesn't need to be a domain you own or resolve to anything real."
  type        = string
  default     = "app.self-healing-sec.local"
}

variable "alb_arn" {
  type = string
}

variable "target_group_arn" {
  type = string
}
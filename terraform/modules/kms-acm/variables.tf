variable "project_name" {
  type = string
}

variable "domain_name" {
  type = string
}

variable "route53_zone_id" {
  type    = string
  default = null
}

variable "alb_arn" {
  type = string
}

variable "target_group_arn" {
  type = string
}
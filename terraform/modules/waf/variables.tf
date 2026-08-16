variable "project_name" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "ami_id" {
  type = string
}

variable "key_pair_name" {
  type    = string
  default = null
}

variable "waf_rate_limit" {
  type    = number
  default = 100
}
terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }

  # Uncomment and configure for team/shared state.
  # backend "s3" {
  #   bucket = "your-terraform-state-bucket"
  #   key    = "self-healing-security/terraform.tfstate"
  #   region = "us-east-1"
  # }
}

provider "aws" {
  region = var.aws_region
}

# Default VPC/subnets keep the lab focused on the security services rather
# than networking. Swap for a custom VPC module in a production build.
data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ami" "amazon_linux_2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

module "config" {
  source       = "./modules/config"
  project_name = var.project_name
}

module "security_hub" {
  source              = "./modules/security-hub"
  project_name        = var.project_name
  notification_email  = var.notification_email
}

module "waf" {
  source         = "./modules/waf"
  project_name   = var.project_name
  vpc_id         = data.aws_vpc.default.id
  subnet_ids     = data.aws_subnets.default.ids
  ami_id         = data.aws_ami.amazon_linux_2023.id
  key_pair_name  = var.key_pair_name
  waf_rate_limit = var.waf_rate_limit
}

module "kms_acm" {
  source           = "./modules/kms-acm"
  project_name     = var.project_name
  domain_name      = var.domain_name
  alb_arn          = module.waf.alb_arn
  target_group_arn = module.waf.target_group_arn
}
variable "aws_region" {}
variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "private_subnet_cidr" { default = "10.0.1.0/24" }
variable "instance_type" { default = "t3.medium" }
variable "key_name" {}
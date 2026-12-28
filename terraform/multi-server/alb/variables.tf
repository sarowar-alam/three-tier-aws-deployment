variable "aws_profile" {
  type    = string
  default = "sarowar-own"
}

variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "ami_id" {
  description = "Ubuntu 26.04 LTS amd64 AMI (ap-south-1)"
  type        = string
  default     = "ami-01a00762f46d584a1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "iam_instance_profile" {
  type    = string
  default = "batch15-SSM-role"
}

variable "key_name" {
  description = "EC2 key pair name for SSH (optional; SSM is primary access method)"
  type        = string
  default     = "sarowar-own"
}

variable "db_password" {
  description = "PostgreSQL bmi_user password"
  type        = string
  sensitive   = true
}
variable "domain" {
  type    = string
  default = "bmi.sarowar.xyz"
}

variable "route53_zone_id" {
  type    = string
  default = "Z0323767S1I25TB7Y1AT"
}

variable "acm_cert_arn" {
  type    = string
  default = "arn:aws:acm:ap-south-1:522632170425:certificate/f81f7bd1-4717-4558-97f4-231d4f005a39"
}

# ---------------------------
# General Project Identifier
# ---------------------------
variable "project_name" {
  description = "Prefix for all resource names (EC2, RDS, S3, IAM, etc.)"
  type        = string
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name"
  type        = string
}

# ---------------------------
# EC2 Variables
# ---------------------------
variable "ami_id" {
  description = "AMI ID for EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "EC2 key pair name for SSH access (must already exist in AWS)"
  type        = string
}

# ---------------------------
# RDS Variables
# ---------------------------
variable "db_username" {
  description = "Master username for RDS"
  type        = string
  default     = "postgres"
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  default     = "postgres"
}

# ---------------------------
# Networking Variables
# ---------------------------
variable "az1" {
  description = "Primary Availability Zone"
  type        = string
}

variable "az2" {
  description = "Secondary Availability Zone"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

provider "aws" {
  region = "ap-south-1" 
}

module "s3_bucket" {
  source      = "./modules/s3"
  project_name = var.project_name
  bucket_name = var.bucket_name
}

module "ec2_instance" {
  source         = "./modules/ec2"
  ami_id         = var.ami_id
  instance_type  = var.instance_type
  key_name       = var.key_name
  subnet_id  = module.network.subnet_id  # or subnet_ids if list
  project_name  = var.project_name
  bucket_name   = module.s3_bucket.bucket_name
}

module "iam_role" {
  source    = "./modules/iam"
  project_name = var.project_name
}

module "network" {
  source      = "./modules/network"
  vpc_cidr    = "10.0.0.0/16"
  subnet_id_a = var.az1
  subnet_id_b = var.az2
  project_name = var.project_name
}

module "rds_postgres" {
  source              = "./modules/rds"
  db_username         = var.db_username
  db_password         = var.db_password
  subnet_ids         = [module.network.subnet_id_a, module.network.subnet_id_b]
  security_group_ids = tolist(module.ec2_instance.security_group_id)
  project_name        = var.project_name
}

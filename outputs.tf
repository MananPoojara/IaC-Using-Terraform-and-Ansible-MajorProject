# ---------------------------
# S3 Outputs
# ---------------------------
output "s3_bucket_name" {
  value = module.s3_bucket.bucket_name
  description = "Name of the S3 bucket"
}

# ---------------------------
# Network Outputs
# ---------------------------
output "subnet_ids" {
  value = [module.network.subnet_id_a, module.network.subnet_id_b]
  description = "Subnet IDs created in the VPC"
}

# ---------------------------
# EC2 Outputs
# ---------------------------
output "ec2_public_ip" {
  value       = module.ec2_instance.public_ip
  description = "Public IP of the EC2 instance"
}

output "security_group_id" {
  value       = module.ec2_instance.security_group_id
  description = "Security group ID attached to the EC2 instance"
}

# ---------------------------
# RDS Outputs
# ---------------------------
output "rds_endpoint" {
  value       = module.rds_postgres.rds_endpoint
  description = "Connection endpoint for the RDS PostgreSQL instance"
}

output "rds_db_name" {
  value       = module.rds_postgres.db_name
  description = "Database name of the RDS instance"
}

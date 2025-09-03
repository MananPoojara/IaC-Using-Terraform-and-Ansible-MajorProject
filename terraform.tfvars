# Project-wide prefix (used for all resources)
project_name  = "simform-infra"

# EC2 settings
ami_id        = "ami-0006460c3ae9e3f07"   # Amazon Linux 2 (Mumbai region if supported)
instance_type = "t2.micro"
key_name      = "manan"                   # Existing AWS key pair

# RDS credentials (kept hardcoded for MVP)
db_username   = "postgres"
db_password   = "postgres"

# Networking
az1           = "ap-south-1a"
az2           = "ap-south-1b"

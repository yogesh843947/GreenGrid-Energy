# VPC ID
output "vpc_id" {
  description = "GreenGrid VPC ID"
  value       = aws_vpc.greengrid_vpc.id
}

# Subnet ID
output "subnet_id" {
  description = "GreenGrid subnet ID"
  value       = aws_subnet.greengrid_subnet.id
}

# Security Group ID
output "security_group_id" {
  description = "GreenGrid security group ID"
  value       = aws_security_group.greengrid_sg.id
}

# EC2 Instance ID
output "instance_id" {
  description = "GreenGrid EC2 instance ID"
  value       = aws_instance.greengrid_server.id
}

# EC2 Public IP
output "instance_public_ip" {
  description = "Public IP of the GreenGrid server"
  value       = aws_instance.greengrid_server.public_ip
}

# Application URL
output "application_url" {
  description = "GreenGrid application URL after deployment"
  value       = "http://${aws_instance.greengrid_server.public_ip}:5000"
}

# S3 Bucket
output "artifact_bucket_name" {
  description = "S3 bucket for deployment and recovery artifacts"
  value       = aws_s3_bucket.greengrid_storage.id
}

# ==========================================
# GreenGrid Energy - AWS Infrastructure
# ==========================================

# VPC
resource "aws_vpc" "greengrid_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.common_tags, {
    Name = "greengrid-vpc"
  })
}

# Internet Gateway
resource "aws_internet_gateway" "greengrid_igw" {
  vpc_id = aws_vpc.greengrid_vpc.id

  tags = merge(var.common_tags, {
    Name = "greengrid-igw"
  })
}

# Public Subnet
resource "aws_subnet" "greengrid_subnet" {
  vpc_id                  = aws_vpc.greengrid_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(var.common_tags, {
    Name = "greengrid-public-subnet"
  })
}

# Route Table
resource "aws_route_table" "greengrid_route" {
  vpc_id = aws_vpc.greengrid_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.greengrid_igw.id
  }

  tags = merge(var.common_tags, {
    Name = "greengrid-route-table"
  })
}

# Route Table Association
resource "aws_route_table_association" "greengrid_association" {
  subnet_id      = aws_subnet.greengrid_subnet.id
  route_table_id = aws_route_table.greengrid_route.id
}

# Security Group
resource "aws_security_group" "greengrid_sg" {
  name        = "greengrid-security-group"
  description = "Security group for GreenGrid application"
  vpc_id      = aws_vpc.greengrid_vpc.id

  # SSH from approved administrator network
  ingress {
    description = "Restricted SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.admin_cidr]
  }

  # Application access from approved network
  ingress {
    description = "GreenGrid application access"
    from_port   = 5000
    to_port     = 5000
    protocol    = "tcp"
    cidr_blocks = [var.app_access_cidr]
  }

  egress {
    description = "Outbound connectivity"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.common_tags, {
    Name = "greengrid-security-group"
  })
}

# EC2 Virtual Machine
resource "aws_instance" "greengrid_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.greengrid_subnet.id
  vpc_security_group_ids = [aws_security_group.greengrid_sg.id]

  associate_public_ip_address = true

  iam_instance_profile = var.instance_profile_name

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
    encrypted   = true
  }

  metadata_options {
    http_tokens = "required"
  }

  tags = merge(var.common_tags, {
    Name = "greengrid-app-server"
  })
}

# S3 Storage for Deployment and Recovery Artifacts
resource "aws_s3_bucket" "greengrid_storage" {
  bucket_prefix = "greengrid-energy-artifacts-"

  tags = merge(var.common_tags, {
    Name = "greengrid-artifact-storage"
  })
}

# Block Public Access to S3
resource "aws_s3_bucket_public_access_block" "greengrid_block" {
  bucket = aws_s3_bucket.greengrid_storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable S3 Versioning
resource "aws_s3_bucket_versioning" "greengrid_versioning" {
  bucket = aws_s3_bucket.greengrid_storage.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Enable S3 Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "greengrid_encryption" {
  bucket = aws_s3_bucket.greengrid_storage.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

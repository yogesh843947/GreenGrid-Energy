# GreenGrid Energy - Solution Architecture

## Project Overview

GreenGrid Energy is a Solar Farm Operations and
Reliability Portal developed using Python Flask.

The application displays solar generation data
for three solar facilities.

## Technology Stack

Frontend: HTML, CSS, JavaScript
Backend: Python Flask
Containerization: Docker
Source Control: GitHub
CI/CD: GitHub Actions
Infrastructure: Terraform
Configuration Management: Ansible
Monitoring: Prometheus and Grafana
Logging: Loki and Grafana Alloy
Cloud Platform: AWS (proposed)

## Proposed AWS Architecture

1. Users access the GreenGrid web application.
2. The application runs inside Docker on an EC2 VM.
3. The EC2 VM belongs to a VPC and subnet.
4. Security Groups restrict incoming connections.
5. Terraform provisions cloud infrastructure.
6. Ansible configures the Linux server.
7. GitHub Actions tests and builds application images.
8. Approved deployment automation releases the application.
9. Prometheus collects application metrics.
10. Grafana displays monitoring dashboards.
11. Loki stores application logs.
12. S3 stores approved deployment and recovery artifacts.

## Planned Infrastructure

VPC: 10.0.0.0/16
Subnet: 10.0.1.0/24
EC2: t3.micro
EBS: 20 GB encrypted gp3
Storage: S3
Application Port: 5000

## Security

- Restricted SSH access
- Approved IAM instance profile
- Encrypted EBS and S3 storage
- No hardcoded credentials
- Environment-based application configuration
- Human approval for production changes

## Known Limitations

- Cloud deployment is pending.
- Single EC2 instance creates a single point of failure.
- No load balancer or automatic failover.
- Terraform state backend requires approval.
- Monitoring currently runs in the local training VM.
- Production HTTPS and network exposure require review.

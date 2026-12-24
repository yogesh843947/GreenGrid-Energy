# GreenGrid Energy - FinOps Report

## 1. Objective

Optimize the cost of running the GreenGrid Energy
Solar Farm Operations Portal on AWS.

## 2. Planned Cloud Infrastructure

Cloud Provider: AWS
Proposed Region: ap-south-1 (Mumbai)
Environment: Training
Deployment Status: Pending cloud access

## 3. Resource Inventory

| Resource | Configuration | Purpose |
|---|---|---|
| EC2 | t3.micro | Application hosting |
| EBS | 20 GB gp3 | VM storage |
| VPC | 10.0.0.0/16 | Networking |
| Subnet | 10.0.1.0/24 | Application subnet |
| Internet Gateway | One | Internet connectivity |
| Security Group | One | Network access control |
| S3 | One bucket | Artifacts and backups |

## 4. Cost Estimation

Actual AWS billing data is not yet available.

Cost estimates must be obtained using the AWS
Pricing Calculator for the approved region.

Include:
- EC2 hourly and monthly cost
- EBS storage cost
- S3 storage and request cost
- Public IPv4 charges
- Estimated data transfer charges

Monthly EC2 estimate formula:

Hourly EC2 price x 730 hours

Total monthly estimate:

EC2 + EBS + S3 + IPv4 + Data Transfer

## 5. Resource Utilization

Current AWS utilization: Not available.

After deployment, monitor:

- Average CPU utilization
- Memory utilization
- Network traffic
- Storage usage
- Application request volume

## 6. Cost Optimization Recommendations

### Recommendation 1: Right-sizing

Review EC2 CPU and memory utilization.

If utilization remains low, evaluate a smaller
instance after performance testing.

Approval Status: Pending

### Recommendation 2: Stop Idle Resources

Stop approved training resources when not required.

Approval Status: Pending

### Recommendation 3: Storage Optimization

Review unused EBS volumes and old S3 artifacts.

Apply retention policies where approved.

Approval Status: Pending

### Recommendation 4: Resource Cleanup

Use Terraform to identify and remove temporary
infrastructure after the demonstration.

Never delete resources without authorization.

Approval Status: Pending

## 7. Cleanup Procedure

1. Identify all Terraform-managed resources.
2. Confirm backup and evidence retention.
3. Review the proposed destruction plan.
4. Obtain administrator approval.
5. Execute approved cleanup.
6. Verify resource deletion.
7. Record the final resource inventory.

## 8. FinOps Conclusion

GreenGrid Energy uses a small proposed cloud
architecture intended to minimize infrastructure cost.

Final cost estimates and utilization-based
recommendations will be completed after cloud access
and deployment are available.

# GreenGrid Energy - ITIL Service Management

## 1. Incident Management

Incident ID: INC-001
Incident: Solar Operations Portal Unavailable
Priority: High
Environment: Local Training VM
Status: Simulation Pending

Business Impact:
The operations team cannot access solar facility
information while the application is unavailable.

Required Evidence:
- Failed health check
- Grafana alert
- Application logs
- Recovery timeline
- Successful health check after recovery

## 2. Problem Management

Problem ID: PRB-001
Related Incident: INC-001

Root Cause:
Pending incident simulation and investigation.

Investigation Tools:
- Docker logs
- Grafana dashboards
- Prometheus metrics
- Loki logs

Preventive Actions:
To be determined after root cause analysis.

## 3. Change Management

Change ID: CHG-001
Change Type: Controlled Application Failure Simulation
Affected Service: GreenGrid Energy
Environment: Local Training VM

Implementation Plan:
1. Record healthy application status.
2. Obtain trainer approval.
3. Introduce controlled failure.
4. Monitor application availability.
5. Collect logs and metrics.
6. Identify root cause.
7. Obtain recovery approval.
8. Restore healthy application.
9. Verify recovery.

Rollback Script:
scripts/rollback.sh

Approval Status: Pending

## 4. Configuration Management

Configuration Items:

| Item | Configuration |
|---|---|
| Application | GreenGrid Energy |
| Framework | Python Flask |
| Application Version | 1.1.0 |
| Container | greengrid-app |
| Local Port | 5001 |
| Monitoring | Prometheus |
| Dashboard | Grafana |
| Log Collection | Loki and Alloy |
| Infrastructure Automation | Terraform |
| Configuration Automation | Ansible |
| CI Pipeline | GitHub Actions |

Cloud Infrastructure:
Planned, not yet provisioned.

## 5. Knowledge Management

Operational Runbook:
docs/runbooks/greengrid-runbook.md

AIOps Decision Log:
docs/aiops/ai-decision-log.md

Security Checklist:
docs/security/security-checklist.md

FinOps Report:
docs/finops/finops-report.md

## 6. Service Communication

### Draft Stakeholder Incident Update

Subject: GreenGrid Energy - INC-001

The GreenGrid Energy Solar Operations Portal
is undergoing a controlled availability test.

During the simulation, access to the solar
facility dashboard may be temporarily unavailable.

The application will be monitored using
Prometheus, Grafana, and Loki.

Recovery will be performed following approval
and verification procedures.

This is a planned training simulation.

## 7. Incident Closure

Complete after the incident simulation:

Incident Start Time:
Incident Detection Time:
Root Cause:
Recovery Approval:
Recovery Action:
Service Restoration Time:
Total Downtime:
Lessons Learned:

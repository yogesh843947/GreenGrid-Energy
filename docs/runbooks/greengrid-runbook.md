# GreenGrid Energy - Operational Runbook

## 1. Purpose

Provide operational procedures for monitoring,
troubleshooting, and recovering GreenGrid Energy.

## 2. Application Information

Application: GreenGrid Energy
Framework: Python Flask
Container: greengrid-app
Current Healthy Version: 1.1.0
Local Application Port: 5001

## 3. Health Verification

Check application health:

curl http://localhost:5001/health

Expected:

{"status":"healthy","version":"1.1.0"}

## 4. Docker Troubleshooting

Check container:

docker ps --filter name=greengrid-app

Inspect logs:

docker logs greengrid-app --tail 100

Check container configuration:

docker inspect greengrid-app

## 5. Monitoring

Prometheus:
http://localhost:9090

Grafana:
http://localhost:3001

Loki:
http://localhost:3100

Prometheus Query:

up{job="greengrid-energy"}

Expected healthy scrape value: 1

## 6. Incident Response

1. Detect application failure.
2. Record incident start time.
3. Check Grafana alerts.
4. Collect Docker and Loki logs.
5. Verify application health.
6. Identify possible root cause.
7. Review recovery options.
8. Obtain trainer approval.
9. Execute approved recovery.
10. Verify service restoration.

## 7. Recovery Procedure

Recovery script:

./scripts/rollback.sh

Execute only after authorization.

## 8. Recovery Verification

curl -i http://localhost:5001/health

Expected HTTP status: 200

Confirm:
- Dashboard accessible
- Facility information displayed
- Application version correct
- Monitoring operational
- Incident alert resolved

## 9. Known Limitations

- Cloud deployment pending.
- Single application container.
- No automatic failover.
- Recovery requires human approval.
- Prometheus currently uses a container IP.
- Production disaster recovery not validated.

## 10. Incident Closure

Record:
- Incident timeline
- Root cause
- Remediation performed
- Recovery time
- Approval evidence
- Lessons learned


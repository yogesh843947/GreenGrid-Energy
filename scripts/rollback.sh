#!/bin/bash
set -euo pipefail

echo "Starting GreenGrid recovery..."

docker image inspect greengrid-energy:v1.1.0 > /dev/null

docker stop greengrid-app 2>/dev/null || true
docker rm greengrid-app 2>/dev/null || true

docker run -d \
  --name greengrid-app \
  --network monitoring_default \
  -p 127.0.0.1:5001:5000 \
  -e APP_VERSION=1.1.0 \
  greengrid-energy:v1.1.0

echo "Waiting for application recovery..."

for i in $(seq 1 20); do
    if curl -fsS http://localhost:5001/health; then
        echo
        echo "GreenGrid recovery successful!"
        exit 0
    fi
    sleep 2
done

echo "Recovery health check failed."
docker logs greengrid-app --tail 30
exit 1

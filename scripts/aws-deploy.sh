#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "Starting GreenGrid Energy deployment..."

apt-get update
apt-get install -y git python3 python3-venv python3-pip nginx

cd /opt

if [ ! -d GreenGrid-Energy ]; then
    git clone https://github.com/yogesh843947/GreenGrid-Energy.git
fi

cd GreenGrid-Energy

python3 -m venv .venv
.venv/bin/pip install -r requirements.txt
.venv/bin/pip install gunicorn

cat > /etc/systemd/system/greengrid.service <<'EOF'
[Unit]
Description=GreenGrid Energy Flask Application
After=network.target

[Service]
User=root
WorkingDirectory=/opt/GreenGrid-Energy
ExecStart=/opt/GreenGrid-Energy/.venv/bin/gunicorn --workers 2 --bind 127.0.0.1:8000 app.app:app
Restart=always

[Install]
WantedBy=multi-user.target
EOF

cat > /etc/nginx/sites-available/greengrid <<'EOF'
server {
    listen 80;
    server_name _;

    location / {
        proxy_pass http://127.0.0.1:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
EOF

ln -sf /etc/nginx/sites-available/greengrid /etc/nginx/sites-enabled/greengrid
rm -f /etc/nginx/sites-enabled/default

systemctl daemon-reload
systemctl enable --now greengrid

nginx -t
systemctl enable --now nginx
systemctl reload nginx

echo "GreenGrid Energy deployment completed!"
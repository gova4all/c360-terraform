#!/bin/bash
yum update -y
yum install -y python3 git

cd /home/ec2-user
python3 -m venv venv
source venv/bin/activate

pip install fastapi uvicorn requests

cat <<EOF > api.py
from fastapi import FastAPI
app = FastAPI()

@app.get("/health")
def health():
    return {"status":"ok"}
EOF

cat <<EOF > /etc/systemd/system/c360.service
[Unit]
Description=C360 Agent API
After=network.target

[Service]
User=ec2-user
WorkingDirectory=/home/ec2-user
ExecStart=/home/ec2-user/venv/bin/uvicorn api:app --host 0.0.0.0 --port 8000
Restart=always

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable c360
systemctl start c360
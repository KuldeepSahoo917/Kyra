#!/bin/bash
set -euo pipefail

REGION="ap-south-1"
PARAM_PATH="/kyra/prod/"
ENV_FILE="/root/Kyra/backend/.env"

umask 077
trap 'rm -f "$ENV_FILE"' EXIT

echo "Retrieving Kyra parameters from AWS SSM..."

aws ssm get-parameters-by-path \
  --path "$PARAM_PATH" \
  --recursive \
  --with-decryption \
  --region "$REGION" \
  --output json |
python3 -c '
import json, sys

allowed = {
    "NODE_ENV", "PORT", "MONGO_URI", "JWT_SECRET",
    "JWT_EXPIRE", "CLOUDINARY_CLOUD_NAME",
    "CLOUDINARY_API_KEY", "CLOUDINARY_API_SECRET",
    "CLIENT_URL"
}

params = json.load(sys.stdin)["Parameters"]

with open("/root/Kyra/backend/.env", "w") as f:
    for p in params:
        name = p["Name"].rsplit("/", 1)[-1]
        if name in allowed:
            f.write(name + "=" + json.dumps(p["Value"]) + "\n")
'

chmod 600 "$ENV_FILE"

echo "Starting Kyra containers..."

docker compose -f docker-compose.prod.yml up -d --build

echo "Kyra deployment command completed."

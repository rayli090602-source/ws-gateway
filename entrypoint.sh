#!/bin/sh
set -e
PORT="${PORT:-3000}"
UUID="${X_UUID:?X_UUID env var is required}"
WSPATH="${X_PATH:-/}"
cat > /app/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "tag": "in",
      "listen": "0.0.0.0",
      "port": ${PORT},
      "protocol": "vless",
      "settings": { "clients": [{ "id": "${UUID}" }], "decryption": "none" },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WSPATH}" }
      }
    }
  ],
  "outbounds": [{ "tag": "direct", "protocol": "freedom" }]
}
EOF
echo "starting xray on port ${PORT} path ${WSPATH}"
exec /app/xray run -c /app/config.json

#!/bin/sh
set -e
PORT="${PORT:-3000}"
UUID="${X_UUID:?X_UUID env var is required}"
WSPATH="${X_PATH:-/}"
CHAIN_UUID="7adf73e6-0f60-4862-9708-d8fbf39dbe37"
cat > /app/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "tag": "in",
      "listen": "0.0.0.0",
      "port": ${PORT},
      "protocol": "vless",
      "settings": { "clients": [{ "id": "${UUID}" }, { "id": "${CHAIN_UUID}" }], "decryption": "none" },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WSPATH}" }
      }
    }
  ],
  "outbounds": [
    { "tag": "direct", "protocol": "freedom" },
    {
      "tag": "la-reality",
      "protocol": "vless",
      "settings": { "vnext": [{ "address": "198.84.94.40", "port": 80, "users": [{ "id": "ae86e954-a9c1-4861-8cc1-b8f33dcf6a6c", "encryption": "none", "flow": "xtls-rprx-vision" }] }] },
      "streamSettings": {
        "network": "tcp",
        "security": "reality",
        "realitySettings": { "serverName": "www.python.org", "fingerprint": "chrome", "publicKey": "42sF-DsJWYn_U8hpTf3tYNTya_VYLIBmKq-Evfvf9TU", "shortId": "c917662d788198e3" }
      }
    }
  ],
  "routing": { "rules": [{ "type": "field", "user": ["${CHAIN_UUID}"], "outboundTag": "la-reality" }] }
}
EOF
echo "starting xray on port ${PORT} path ${WSPATH}"
exec /app/xray run -c /app/config.json

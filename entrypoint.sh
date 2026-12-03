#!/bin/sh
# 从 Fly.io 环境变量读取 UUID / WS_PATH / PORT，生成 xray 配置并启动
set -eu

if [ -z "${UUID:-}" ]; then
  echo "错误: 请在 Fly.io 服务的 Secrets 里设置 UUID" >&2
  exit 1
fi
WS_PATH="${WS_PATH:-/ray}"
PORT="${PORT:-8080}"

cat > /tmp/config.json <<EOF
{
  "log": { "loglevel": "warning" },
  "inbounds": [
    {
      "port": ${PORT},
      "protocol": "vless",
      "settings": {
        "clients": [ { "id": "${UUID}" } ],
        "decryption": "none"
      },
      "streamSettings": {
        "network": "ws",
        "wsSettings": { "path": "${WS_PATH}" }
      }
    }
  ],
  "outbounds": [ { "protocol": "freedom" } ]
}
EOF

exec /usr/local/bin/xray run -c /tmp/config.json

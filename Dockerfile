# Fly.io 上跑 xray（VLESS + WS）
# TLS 由 Fly.io 边缘终止，xray 只监听内部端口 8080
FROM alpine:3.20

ARG XRAY_VERSION=26.11.9
RUN apk add --no-cache ca-certificates unzip wget \
 && wget -q "https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VERSION}/Xray-linux-64.zip" -O /tmp/xray.zip \
 && unzip -q /tmp/xray.zip -d /usr/local/bin xray \
 && chmod +x /usr/local/bin/xray \
 && rm -f /tmp/xray.zip

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

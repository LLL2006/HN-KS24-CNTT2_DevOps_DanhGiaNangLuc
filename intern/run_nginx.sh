#!/bin/sh
# Mục 4.1.2 – chạy trang tĩnh bằng image nginx có sẵn. Viết lệnh bên dưới.
# Script phải chạy được nhiều lần liên tiếp mà không lỗi.
SITE_DIR="$(cd "$(dirname "$0")/site" && pwd)"

docker rm -f nginx-tinh 2>/dev/null || true

MSYS_NO_PATHCONV=1 docker run -d \
  --name nginx-tinh \
  --restart always \
  -p 8083:80 \
  -v "$SITE_DIR:/usr/share/nginx/html:ro" \
  nginx:1.26-alpine
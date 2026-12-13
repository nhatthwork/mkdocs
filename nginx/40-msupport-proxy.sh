#!/bin/sh
# Chạy tự động lúc container nginx khởi động (/docker-entrypoint.d/).
# Sinh /etc/nginx/msupport-proxy.conf cho location /api/integration-solutions từ biến môi trường:
#   MSUPPORT_API_KEY   (bắt buộc) khóa X-Api-Key của msupport — chỉ nằm phía server, không đóng vào image
#   MSUPPORT_API_BASE  (tùy chọn) mặc định https://msupport.minvoice.com.vn
# Thiếu khóa: site docs vẫn chạy bình thường, riêng API trả 503.
set -eu

OUT=/etc/nginx/msupport-proxy.conf
BASE="${MSUPPORT_API_BASE:-https://msupport.minvoice.com.vn}"
KEY="${MSUPPORT_API_KEY:-}"

umask 077

if [ -z "$KEY" ]; then
    echo "$0: MSUPPORT_API_KEY chưa đặt -> /api/integration-solutions sẽ trả 503" >&2
    cat > "$OUT" <<'EOF'
default_type application/json;
return 503 '{"ok":false,"error":"Proxy chưa được cấu hình khóa API."}';
EOF
    exit 0
fi

# Thoát ký tự cho chuỗi trong dấu nháy kép của nginx: \ và " thêm \ phía trước, $ viết thành ${dollar}
esc=$(printf '%s' "$KEY" | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/\$/${dollar}/g')

# proxy_pass dùng biến + resolver để nginx phân giải tên lúc chạy: msupport mất DNS
# cũng không làm site docs khởi động lỗi.
ns=$(awk '/^nameserver/ { print $2; exit }' /etc/resolv.conf)
case "$ns" in *:*) ns="[$ns]" ;; esac

cat > "$OUT" <<EOF
resolver ${ns:-127.0.0.11} valid=300s;
resolver_timeout 5s;
set \$msupport_base "$BASE";
proxy_pass \$msupport_base/api/integration-solutions\$is_args\$args;
proxy_ssl_server_name on;
proxy_set_header X-Api-Key "$esc";
proxy_set_header Cookie "";
proxy_set_header Authorization "";
EOF

echo "$0: proxy /api/integration-solutions -> $BASE (resolver ${ns:-127.0.0.11})"

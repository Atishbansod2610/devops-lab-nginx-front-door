#!/usr/bin/env bash
# Run with: sudo ./teardown.sh
[ "$(id -u)" -eq 0 ] || { echo "Run with sudo" >&2; exit 1; }
pkill -KILL -f 'uvicorn api.main:app --host 127.0.0.1' 2>/dev/null; sleep 1
rm -f /etc/nginx/sites-enabled/clippy* /etc/nginx/sites-available/clippy* /etc/nginx/conf.d/clippy* 2>/dev/null
rm -rf /var/www/clippy-errors /var/lib/clippy-nginx
sed -i -E '/# clippy-nginx$/d; /^[0-9.]+[[:space:]]+(www\.)?clippy\.test([[:space:]]|$)/d' /etc/hosts   # only this lab's names (network-tickets has its own)
systemctl reload nginx 2>/dev/null
userdel -f clippy 2>/dev/null; rm -rf /opt/clippy
echo "Lab environment removed. (Nginx itself stays installed.)"

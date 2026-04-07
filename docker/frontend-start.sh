#!/usr/bin/env sh
set -eu

API_BASE_URL="${API_BASE_URL:-http://localhost:8091}"

cat > /app/frontend/config.js <<EOF
window.APP_CONFIG = {
  API_BASE_URL: "${API_BASE_URL}"
};
EOF

exec python -m http.server 3005 --directory /app/frontend

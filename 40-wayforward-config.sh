#!/bin/sh
set -eu
# These are public browser addresses, never credentials.
validate_origin() {
  case "$1" in *[!a-zA-Z0-9.:/-]*) return 1;; esac
  printf '%s\n' "$1" | grep -Eq '^https?://[A-Za-z0-9][A-Za-z0-9.-]*(:[0-9]{1,5})?/?$'
}
for name in WAYFORWARD_API_ORIGIN MAIN_CRM_ORIGIN WHATSAPP_CRM_ORIGIN; do
  case "$name" in
    WAYFORWARD_API_ORIGIN) value=${WAYFORWARD_API_ORIGIN:-};;
    MAIN_CRM_ORIGIN) value=${MAIN_CRM_ORIGIN:-};;
    WHATSAPP_CRM_ORIGIN) value=${WHATSAPP_CRM_ORIGIN:-};;
  esac
  if ! validate_origin "$value"; then
    echo "Missing or invalid public origin: $name (use scheme and hostname, no path)" >&2
    exit 1
  fi
done
cat > /usr/share/nginx/html/config.js <<EOF
window.WAYFORWARD_API_ORIGIN = "${WAYFORWARD_API_ORIGIN%/}";
window.WAYFORWARD_MAIN_CRM_URL = "${MAIN_CRM_ORIGIN%/}/";
window.WAYFORWARD_WHATSAPP_CRM_URL = "${WHATSAPP_CRM_ORIGIN%/}/";
window.WAYFORWARD_CRM_VERSION = "0.16.12";
EOF

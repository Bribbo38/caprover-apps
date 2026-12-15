#!/bin/sh
set -e

PT="${PAGE_TITLE:-My Links}"
PH="${PAGE_HEADING:-My Links}"
LJ="${LINKS_JSON:-[]}"

cat <<EOF > /usr/share/nginx/html/config.json
{
  "pageTitle": "$(printf '%s' "$PT" | sed 's/"/\\"/g')",
  "pageHeading": "$(printf '%s' "$PH" | sed 's/"/\\"/g')",
  "items": $LJ
}
EOF

exec nginx -g 'daemon off;'
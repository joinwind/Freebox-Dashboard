#!/bin/sh
set -eu

OPTIONS_FILE="/data/options.json"
export FREEBOX_TOKEN_FILE="/data/freebox_token.json"
export PORT="3000"
export NODE_ENV="production"

if [ -f "$OPTIONS_FILE" ]; then
  FREEBOX_HOST=$(node -e "const fs = require('fs'); const o = JSON.parse(fs.readFileSync('$OPTIONS_FILE', 'utf8')); console.log(o.freebox_host || 'mafreebox.freebox.fr');")
  export FREEBOX_HOST
else
  export FREEBOX_HOST="${FREEBOX_HOST:-mafreebox.freebox.fr}"
fi

echo "Starting FreeboxOS Ultra Dashboard (FREEBOX_HOST=${FREEBOX_HOST}, PORT=${PORT})..."
exec node /app/dist-server/index.js

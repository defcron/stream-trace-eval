#!/usr/bin/env bash
set -eu
export PROMPTFOO_DISABLE_TELEMETRY=1
set +e
npx -y promptfoo@0.128.0 eval -c promptfooconfig.yaml --output results.json
status=$?
set -e
if [ "$status" -ne 100 ]; then
  echo "Expected evaluation failure exit 100, got $status" >&2
  exit 1
fi
node -e 'const r=require("./results.json").results.stats; if(r.successes!==1 || r.failures!==1 || r.errors!==0) { console.error(r); process.exit(1) }'
echo "Verified the valid trace passed and the incomplete trace failed."

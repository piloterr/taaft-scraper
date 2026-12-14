#!/usr/bin/env bash
# There's An AI For That Tool API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./tool.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/taaft/tool" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://theresanaiforthat.com/ai/chatgpt/

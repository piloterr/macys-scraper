#!/usr/bin/env bash
# Macy's Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/macys/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.macys.com/shop/product/cupshe-womens-off-the-shoulder-lace-trim-a-line-midi-dress?ID=28944131'

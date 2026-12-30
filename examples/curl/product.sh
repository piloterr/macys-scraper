#!/usr/bin/env bash
# Macy's Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/macys/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.macys.com/shop/product/levis-mens-extra-baggy-jeans?ID=23737111'

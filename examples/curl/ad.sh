#!/usr/bin/env bash
# Cars.com Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/carscom/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.cars.com/vehicledetail/b78ea664-0a57-4761-aba4-c487c6e48f58/

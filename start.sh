
#!/bin/bash
set -e

# Explicitly select IPv4 address
CONTAINER_IP=$(hostname -i | tr ' ' '\n' | grep -m1 -E '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$')

if [ -z "$CONTAINER_IP" ]; then
  echo "Error: No IPv4 address found"
  exit 1
fi

echo "Starting DeepSeek Harness on ${CONTAINER_IP}:3080"

exec dsh web \
  --host "$CONTAINER_IP" \
  --port 3080 \
  --public-url "$DSH_PUBLIC_URL" \
  --trusted-host "$DSH_TRUSTED_HOST" \
  --no-open


#!/bin/bash
set -e

CONTAINER_IP=$(hostname -i | awk '{print $1}')

exec dsh web \
  --host "$CONTAINER_IP" \
  --port 3080 \
  --public-url "$DSH_PUBLIC_URL" \
  --trusted-host "$DSH_TRUSTED_HOST" \
  --no-open

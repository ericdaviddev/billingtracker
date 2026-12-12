#!/bin/bash
set -euo pipefail

psql --username "$POSTGRES_USER" \
     --dbname "$POSTGRES_DB" \
	 --set=ON_ERROR_STOP=1 \
	 --set=app_password="$BILLING_APP_PASSWORD" <<'SQL'
ALTER ROLE billing_app WITH PASSWORD :'app_password';
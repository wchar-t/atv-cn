#!/usr/bin/env bash
set -euo pipefail

# Aguarda o banco subir (simples; em prod use wait-for-it/pg_isready com loop)
if [ -n "${POSTGRES_HOST:-}" ]; then
  echo "Aguardando Postgres em $POSTGRES_HOST:$POSTGRES_PORT..."
  for i in {1..30}; do
    python - <<'PY'
import sys, psycopg2, os
try:
    psycopg2.connect(
        dbname=os.environ.get("POSTGRES_DB"),
        user=os.environ.get("POSTGRES_USER"),
        password=os.environ.get("POSTGRES_PASSWORD"),
        host=os.environ.get("POSTGRES_HOST"),
        port=os.environ.get("POSTGRES_PORT","5432"),
        connect_timeout=2,
    )
    sys.exit(0)
except Exception as e:
    sys.exit(1)
PY
    if [ $? -eq 0 ]; then break; fi
    sleep 1
  done
fi

# makemigrations não ideal porem..
python manage.py makemigrations --noinput
python manage.py migrate --noinput
python manage.py collectstatic --noinput

exec gunicorn atvcn.wsgi:application \
  --bind 0.0.0.0:8000 \
  --workers ${GUNICORN_WORKERS:-3} \
  --timeout ${GUNICORN_TIMEOUT:-30} \
  --access-logfile - --error-logfile -

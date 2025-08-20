#!/bin/sh
set -e
# Wait for Postgres
echo "Waiting for Postgres..."
./wait-for-it.sh postgres 5432 -- echo "Postgres is up"

# Apply database migrations
echo "Applying database migrations..."
./venv/bin/python app/manage.py migrate

# Create superuser if it doesn't exist
echo "Creating superuser if not exists..."
DJANGO_SUPERUSER_USERNAME=${DJANGO_SUPERUSER_USERNAME:-admin}
DJANGO_SUPERUSER_EMAIL=${DJANGO_SUPERUSER_EMAIL:-admin@example.com}
DJANGO_SUPERUSER_PASSWORD=${DJANGO_SUPERUSER_PASSWORD:-password}

./venv/bin/python app/manage.py shell <<EOF
from django.contrib.auth import get_user_model
User = get_user_model()
if not User.objects.filter(username="$DJANGO_SUPERUSER_USERNAME").exists():
    User.objects.create_superuser(
        username="$DJANGO_SUPERUSER_USERNAME",
        email="$DJANGO_SUPERUSER_EMAIL",
        password="$DJANGO_SUPERUSER_PASSWORD"
    )
EOF

echo "collecting static files"

mkdir -p "${DJANGO_STATIC_ROOT:-/app/static}" "${DJANGO_MEDIA_ROOT:-/app/media}"
chown -R BackendUser:BackendGroup "${DJANGO_STATIC_ROOT:-/app/static}" "${DJANGO_MEDIA_ROOT:-/app/media}"

./venv/bin/python app/manage.py collectstatic --noinput

# Start the server
echo "Starting Django server..."
# exec ./venv/bin/python app/manage.py runserver 0.0.0.0:8000
cd app/
exec ../venv/bin/gunicorn app.wsgi:application --env DJANGO_SETTINGS_MODULE=app.settings --bind 0.0.0.0:8000

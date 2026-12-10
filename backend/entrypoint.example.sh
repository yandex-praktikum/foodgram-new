#!/bin/sh
# Скопируйте в entrypoint.sh рядом с manage.py.
# MEDIA_ROOT в settings — BASE_DIR / 'media' (в контейнере /app/media).
# STATIC_ROOT — каталог collectstatic; копируем в volume /backend_static для nginx.

set -e

python manage.py migrate --noinput
python manage.py collectstatic --noinput
mkdir -p /backend_static
cp -r /app/collected_static/. /backend_static/
# Замените foodgram на имя вашего пакета с wsgi.py
gunicorn --bind 0.0.0.0:8000 foodgram.wsgi

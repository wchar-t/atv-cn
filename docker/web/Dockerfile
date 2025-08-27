FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1


RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential libpq-dev gcc \
    libjpeg62-turbo-dev zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*


RUN useradd --create-home --shell /bin/bash django
WORKDIR /app

COPY app/requirements.txt /app/requirements.txt
RUN pip install --upgrade pip && pip install -r /app/requirements.txt \
    gunicorn

COPY app/ /app/

COPY docker/web/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh && chown -R django:django /app

RUN mkdir -p /vol/static /vol/media && chown -R django:django /vol

USER django

ENV DJANGO_SETTINGS_MODULE=atvcn.settings

EXPOSE 8000

ENTRYPOINT ["/entrypoint.sh"]

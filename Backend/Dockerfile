FROM python:3.13.6-slim-trixie

RUN groupadd --system BackendGroup && useradd --system --no-create-home --gid BackendGroup BackendUser && mkdir /app \
&& chown BackendUser:BackendGroup /app
RUN apt-get update && apt-get install -y bash netcat-openbsd && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY scripts/wait-for-it.sh scripts/entrypoint.sh ./
RUN chmod +x ./wait-for-it.sh ./entrypoint.sh

RUN mkdir /app/static /app/media \
    && chown BackendUser:BackendGroup /app/static /app/media

USER BackendUser

COPY ./requirements.txt .
RUN python -m venv venv \
&& ./venv/bin/pip install -r requirements.txt

EXPOSE 8000
COPY --chown=BackendUser:BackendGroup ./app ./app
# CMD [ "./venv/bin/python", "app/manage.py", "runserver", "0.0.0.0:8000" ]

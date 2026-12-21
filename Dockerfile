FROM python:3.13-alpine

RUN apk add --no-cache ipmitool

WORKDIR /opt/p2afan
COPY p2afan/ ./p2afan/
COPY config/config.toml /etc/p2afan/config.toml
COPY bin/p2afan /usr/local/bin/p2afan

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

ENTRYPOINT ["/usr/local/bin/p2afan"]

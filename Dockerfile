FROM ubuntu:24.04

# ttyd serves a terminal over HTTP; the rest is what run.sh needs
RUN apt-get update \
    && apt-get install -y --no-install-recommends ttyd curl ca-certificates tar xz-utils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY run.sh .
RUN chmod +x run.sh

# Listen on Render's $PORT and refuse to start without a password
CMD ["sh", "-c", "exec ttyd -W -p \"${PORT:-10000}\" -c \"admin:${TTYD_PASSWORD:?Set TTYD_PASSWORD in Render}\" ./run.sh"]

FROM python:3.11-slim-bookworm

ARG DEBIAN_PACKAGES="build-essential curl"
ENV DEBIAN_FRONTEND=noninteractive
ENV LANG=C.UTF-8
ENV PYTHONUNBUFFERED=1

RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get install -y --no-install-recommends ca-certificates $DEBIAN_PACKAGES && \
    rm -rf /var/lib/apt/lists/* && \
    pip install --no-cache-dir --upgrade pip && \
    pip install uv && \
    useradd -ms /bin/bash app -d /home/app -u 1000 && \
    mkdir -p /app && \
    chown -R app:app /app /home/app

USER app
WORKDIR /app

COPY --chown=app:app pyproject.toml uv.lock ./
RUN uv sync --frozen

COPY --chown=app:app . .

ENTRYPOINT ["/bin/bash"]
CMD ["-c", "source /app/.venv/bin/activate && exec bash"]
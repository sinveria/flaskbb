FROM python:3.12.16-slim-bookworm

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_LINK_MODE=copy

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libpq-dev \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --python 3.12 --group dev --no-install-project

COPY . .
RUN mkdir -p /app/logs /app/instance && chmod +x /app/scripts/docker-entrypoint.sh
RUN uv sync --frozen --python 3.12 --group dev

EXPOSE 5000

ENTRYPOINT ["/app/scripts/docker-entrypoint.sh"]
CMD ["uv", "run", "--python", "3.12", "flaskbb", "run", "--host", "0.0.0.0", "--port", "5000"]
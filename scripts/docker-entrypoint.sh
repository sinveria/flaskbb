#!/usr/bin/env bash
set -e

mkdir -p /app/logs /app/instance

if [ ! -f /app/flaskbb.cfg ]; then
    uv run --python 3.12 python - <<'PY'
import secrets
from pathlib import Path

cfg_path = Path("/app/flaskbb.cfg")
cfg_path.write_text(
    f"""SECRET_KEY = "{secrets.token_hex(32)}"
SQLALCHEMY_DATABASE_URI = "sqlite:////app/instance/flaskbb.sqlite"
""",
    encoding="utf-8",
)
PY
fi

if [ ! -f /app/instance/flaskbb.sqlite ]; then
    printf "admin\nadmin@example.com\nadmin\nadmin\n" | uv run --python 3.12 flaskbb install || true
fi

exec "$@"
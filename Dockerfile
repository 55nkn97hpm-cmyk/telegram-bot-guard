FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PIP_NO_CACHE_DIR=1
WORKDIR /app
COPY telegram-bot-guard.zip /tmp/telegram-bot-guard.zip
RUN python -c "import zipfile; zipfile.ZipFile('/tmp/telegram-bot-guard.zip').extractall('/app')"
WORKDIR /app/telegram-bot-guard
RUN printf '\n[tool.setuptools.packages.find]\ninclude = ["app*"]\n' >> pyproject.toml && pip install .
CMD ["sh", "-c", "alembic upgrade head && exec python -m app"]

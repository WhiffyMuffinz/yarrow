FROM python:3.15-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e

# Build context is the repository root so that the shared ../packages/yarrow-db
# path dependency resolves. The repo layout is preserved inside the image.
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y gcc libpq-dev && rm -rf /var/lib/apt/lists/*

# Install poetry
RUN pip install poetry==2.5.2

# Copy the shared package first, then the service's dependency manifests
COPY packages/ /app/packages/
COPY worker/pyproject.toml worker/poetry.lock* /app/worker/

WORKDIR /app/worker

# Install dependencies
RUN poetry config virtualenvs.create false \
    && poetry install --no-interaction --no-ansi --no-root

# Copy application code
COPY worker/ /app/worker/

CMD ["celery", "-A", "app.celery_app", "worker", "--loglevel=info"]

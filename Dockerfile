
FROM python:3.12-slim

WORKDIR /app

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Copy dependency configuration
COPY pyproject.toml uv.lock ./
COPY README.md ./

# Install project dependencies and the application
RUN uv sync --locked --no-dev

# Copy application source code
COPY src/ ./src/

# Make the application package available
ENV PYTHONPATH=/app/src

# Run the application
CMD ["uv", "run", "--no-sync", "python", "-m", "greenwashing.main"]

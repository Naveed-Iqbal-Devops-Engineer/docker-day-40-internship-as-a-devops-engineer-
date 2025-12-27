# Stage 1: Builder
FROM python:3.10-slim AS builder

WORKDIR /app

# Install build dependencies (only in builder stage)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libffi-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first (better caching)
COPY requirements.txt .

# Create virtual environment and install dependencies
RUN python -m venv /app/venv \
    && /app/venv/bin/pip install --upgrade pip \
    && /app/venv/bin/pip install --no-cache-dir -r requirements.txt

# Stage 2: Runtime
FROM python:3.10-slim

WORKDIR /app

# Create non-root user and group
RUN addgroup --system appgroup \
    && adduser --system --ingroup appgroup --home /home/appuser appuser \
    && chown -R appuser:appgroup /app

# Copy venv and application code from builder
COPY --from=builder /app/venv /app/venv
COPY --chown=appuser:appgroup . .

# Switch to non-root user
USER appuser

# Set PATH to use venv python/pip
ENV PATH="/app/venv/bin:${PATH}"

# Expose application port
EXPOSE 1001

# Run Flask app
CMD ["python", "app.py"]

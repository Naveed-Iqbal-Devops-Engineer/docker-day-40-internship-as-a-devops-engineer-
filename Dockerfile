<<<<<<< HEAD
=======
<<<<<<< HEAD
>>>>>>> 3383d3e (updating......)
#Pull lighweight python image from DockerHub
FROM python:3.10-slim

#Setup working directory
WORKDIR /app

COPY . .

RUN pip install -r requirements.txt

EXPOSE 8000

CMD ["python","app.py"]
<<<<<<< HEAD
=======
=======
# Stage 1: Builder
FROM python:3.10-alpine AS builder

WORKDIR /app

# Install build dependencies (only in builder stage)
RUN apk add --no-cache gcc musl-dev libffi-dev

# Copy requirements first (better caching)
COPY requirements.txt .

# Create virtual environment and install dependencies
RUN python -m venv /app/venv \
    && /app/venv/bin/pip install --upgrade pip \
    && /app/venv/bin/pip install --no-cache-dir -r requirements.txt

# Stage 2: Runtime
FROM python:3.10-alpine

WORKDIR /app

# Create non-root user and group
RUN addgroup -S appgroup \
    && adduser -S appuser -G appgroup \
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
>>>>>>> e17586a (updating...)
>>>>>>> 3383d3e (updating......)

# ---------- builder ----------
FROM python:3.11-slim AS builder
WORKDIR /build

# Install build dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
 && rm -rf /var/lib/apt/lists/*

COPY app/requirements.txt .

# Create venv and set path
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Upgrade pip and build tools
RUN pip install --upgrade pip setuptools wheel

# Build and install dependencies into the venv
RUN pip wheel --no-cache-dir --wheel-dir=/wheels -r requirements.txt \
 && pip install --no-cache-dir --no-index --find-links=/wheels -r requirements.txt

# Copy application code
COPY app/ /build/app

# ---------- runtime ----------
FROM python:3.11-slim
RUN addgroup --system appgroup && adduser --system --ingroup appgroup appuser

WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

COPY --from=builder /build/app /app
RUN chown -R appuser:appgroup /app /opt/venv

USER appuser
EXPOSE 5000

# Start the app with Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app", "--workers", "2"]


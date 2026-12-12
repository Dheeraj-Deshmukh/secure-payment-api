
FROM python:3.10-slim

WORKDIR /app

# Update Debian OS packages
RUN apt-get update && apt-get upgrade -y \
    && rm -rf /var/lib/apt/lists/*

# Update Python packaging tools
RUN python -m pip install --no-cache-dir --upgrade pip setuptools wheel

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app/ ./app/

# Create a non-root user
RUN useradd --create-home appuser \
    && chown -R appuser:appuser /app
# BuildKit secret demonstration
RUN --mount=type=secret,id=api_token \
    if [ -s /run/secrets/api_token ]; then \
        echo "SUCCESS: GitHub secret accessed"; \
    else \
        echo "FAILED: Secret not found"; exit 1; \
    fi
# Switch to non-root user
USER appuser

EXPOSE 5000

CMD ["python", "app/main.py"]

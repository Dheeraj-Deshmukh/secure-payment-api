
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
    test -s /run/secrets/api_token \
    && echo "GitHub API secret accessed successfully"
# Switch to non-root user
USER appuser

EXPOSE 5000

CMD ["python", "app/main.py"]

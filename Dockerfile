FROM python:3.12-slim
WORKDIR /build
COPY velas-server.zip .
RUN python -c "import zipfile; zipfile.ZipFile('velas-server.zip').extractall('/app')" && rm velas-server.zip
WORKDIR /app/velas-server
RUN pip install --no-cache-dir -r requirements-cloud.txt && mkdir -p /data
ENV BROKER=deriv DB_PATH=/data/velas.db BACKUP_DIR=/data/backups TRUST_PROXY=true
CMD ["sh", "-c", "uvicorn velas.api:app --host 0.0.0.0 --port ${PORT:-8000}"]

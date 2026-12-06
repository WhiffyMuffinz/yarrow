# Lightweight orchestrator: crops PP-StructureV3's detected blocks and sends
# each to a VLM for recognition. It's pure
# HTTP glue, so it stays cheap and CPU-only regardless of cluster size.
FROM python:3.15-slim@sha256:08a4c22c92b79ec821a7ad49768480039ee5b7accac3955228e75366e30abc8e

WORKDIR /app

RUN pip install --no-cache-dir fastapi "uvicorn[standard]" httpx==0.28.1 pillow

COPY hybrid_gateway.py /app/hybrid_gateway.py
COPY otsl.py /app/otsl.py

EXPOSE 8080
CMD ["python3", "hybrid_gateway.py"]

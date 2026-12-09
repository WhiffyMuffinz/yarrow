# Lightweight orchestrator: crops PP-StructureV3's detected blocks and sends
# each to a VLM for recognition. It's pure
# HTTP glue, so it stays cheap and CPU-only regardless of cluster size.
FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7

WORKDIR /app

RUN pip install --no-cache-dir fastapi "uvicorn[standard]" httpx==0.28.1 pillow

COPY hybrid_gateway.py /app/hybrid_gateway.py
COPY otsl.py /app/otsl.py

EXPOSE 8080
CMD ["python3", "hybrid_gateway.py"]

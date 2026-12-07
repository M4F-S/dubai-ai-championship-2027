FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

RUN apt-get update && apt-get install -y --no-install-recommends \
        gcc \
        make \
        libc6-dev \
        libsqlite3-dev \
        libcurl4-openssl-dev \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY . /app

# Compile native Linux C99 safety kernels + unified shared library (libdubai_adapters.so)
RUN make clean && make all && \
    python3 -c "import bridge.c99_bindings as b; assert b._lib is not None, 'libdubai_adapters.so failed to load'; print('C99 native library verified:', b._lib_path)" && \
    mkdir -p /app/data /app/build/voice_cache

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD python3 -c "import urllib.request; r = urllib.request.urlopen('http://127.0.0.1:8080/api/health', timeout=3); assert r.status == 200"

CMD ["python3", "bridge/server.py", "--host", "0.0.0.0", "--port", "8080", "--provider", "deterministic"]

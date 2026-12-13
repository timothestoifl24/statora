# syntax=docker/dockerfile:1

ARG PYTHON_VERSION=3.15.0

# ---- build: Python + dependencies in a virtualenv ----------------------------------------------
FROM docker.io/library/debian:trixie-slim AS build
ARG PYTHON_VERSION
COPY --from=ghcr.io/astral-sh/uv:0.13.0 /uv /usr/local/bin/uv

# xmlsec (SAML) and lxml are compiled against the same system libxml2: xmlsec has no wheels for
# every Python version, and mixing lxml's bundled libxml2 with a system one breaks at runtime.
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates build-essential pkg-config \
      libxml2-dev libxslt1-dev zlib1g-dev libxmlsec1-dev libxmlsec1-openssl \
 && rm -rf /var/lib/apt/lists/*

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy \
    UV_PYTHON_INSTALL_DIR=/opt/python \
    UV_PYTHON_PREFERENCE=only-managed
RUN uv python install "${PYTHON_VERSION}"

WORKDIR /app
COPY pyproject.toml uv.lock README.md LICENSE THIRD_PARTY_LICENSES.md ./
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --frozen --no-dev --extra saml --no-install-project --python "${PYTHON_VERSION}" \
      --no-binary-package xmlsec --no-binary-package lxml

COPY src ./src
RUN --mount=type=cache,target=/root/.cache/uv \
    uv sync --frozen --no-dev --extra saml --no-editable --python "${PYTHON_VERSION}" \
      --no-binary-package xmlsec --no-binary-package lxml

# Drop debug symbols from the compiled packages (lxml, xmlsec, …) and build-only files to keep the
# runtime image small. Never strip the interpreter under /opt/python: uv already installs a stripped
# build, and stripping it again breaks its symbol versioning on amd64.
RUN find /app/.venv -type f \( -name '*.so' -o -name '*.so.*' \) -exec strip --strip-unneeded {} + \
 && rm -rf /opt/python/*/include /opt/python/*/share

# ---- runtime ---------------------------------------------------------------------------------
FROM docker.io/library/debian:trixie-slim
LABEL org.opencontainers.image.title="statora" \
      org.opencontainers.image.description="Self-hosted uptime monitoring and status pages"

# Shared libraries only (no compilers): libxml2/libxslt for lxml, libxmlsec1 for SAML.
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates libxml2 libxslt1.1 libxmlsec1 libxmlsec1-openssl \
 && rm -rf /var/lib/apt/lists/* \
 && useradd --system --uid 10001 --no-create-home --home-dir /app statora

WORKDIR /app
# The virtualenv links to the interpreter, so both keep the paths they were built with.
COPY --from=build /opt/python /opt/python
COPY --from=build /app/.venv /app/.venv

# Full release name shown in the UI and API, e.g. "0.2.0" or "0.2.0-beta.3" (set by CI).
ARG STATORA_BUILD_VERSION=""
LABEL org.opencontainers.image.version="${STATORA_BUILD_VERSION}"

# FORWARDED_ALLOW_IPS: a reverse proxy reaches the container over a private network. Never use
# "*": the login rate limit keys on the client address, which any peer could then choose.
ENV PATH="/app/.venv/bin:$PATH" \
    STATORA_BUILD_VERSION="${STATORA_BUILD_VERSION}" \
    PYTHONUNBUFFERED=1 \
    STATORA_HOST=0.0.0.0 \
    STATORA_PORT=8000 \
    FORWARDED_ALLOW_IPS="127.0.0.1,::1,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16,fc00::/7"

# Post-quantum key exchange on outbound TLS: OpenSSL 3.5 and later offer the hybrid X25519MLKEM768
# group by default, and Statora never overrides the TLS groups. Fail the build if any OpenSSL the
# image uses is older: Python's own (stdlib ssl: HTTP, SQL, LDAP, OIDC and SAML metadata fetches),
# the one in the cryptography wheel (pyOpenSSL) and the system libcrypto (xmlsec, for SAML).
RUN python - <<'PY'
import ctypes, ssl, sys
from cryptography.hazmat.backends.openssl import backend

MIN = 0x30500000  # OpenSSL 3.5.0
libcrypto = ctypes.CDLL("libcrypto.so.3")
libcrypto.OpenSSL_version_num.restype = ctypes.c_ulong
found = {
    "python ssl": ssl.OPENSSL_VERSION_NUMBER,
    "cryptography": backend.openssl_version_number(),
    "system libcrypto": libcrypto.OpenSSL_version_num(),
}
for name, number in found.items():
    print(f"{name}: OpenSSL {number:#x}")
old = [name for name, number in found.items() if number < MIN]
sys.exit(f"OpenSSL older than 3.5 (no ML-KEM key exchange): {', '.join(old)}" if old else 0)
PY

USER statora
EXPOSE 8000
HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["python", "-c", "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8000/healthz', timeout=4)"]

ENTRYPOINT ["statora"]
CMD ["serve"]

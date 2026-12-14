"""Outbound TLS keeps OpenSSL's default key-exchange groups, which include post-quantum ML-KEM.

OpenSSL 3.5 and later offer the hybrid X25519MLKEM768 group by default. The container image checks
every OpenSSL it ships at build time (see the Dockerfile); these tests keep the two assumptions that
check relies on from regressing in the code and the locked dependencies.
"""

import re
from pathlib import Path

OPENSSL_3_5 = 0x30500000
SRC = Path(__file__).resolve().parent.parent / "src" / "statora"


def test_cryptography_bundles_openssl_with_ml_kem():
    from cryptography.hazmat.backends.openssl import backend

    assert backend.openssl_version_number() >= OPENSSL_3_5, backend.openssl_version_text()


def test_code_never_overrides_tls_groups_or_ciphers():
    # Pinning curves or ciphers would drop the hybrid ML-KEM group that OpenSSL offers by default.
    pattern = re.compile(r"set_ecdh_curve|set_groups|set_ciphers|set_cipher_list|ssl_ciphers")
    hits = [
        f"{path.relative_to(SRC)}:{number}"
        for path in SRC.rglob("*.py")
        for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1)
        if pattern.search(line)
    ]
    assert not hits, hits

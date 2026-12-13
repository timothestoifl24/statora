#!/bin/sh
# Regenerates every SVG, PNG and ICO in this directory and the copies in
# src/statora/static/brand/ and docs/public/brand/. Needs uv; nothing else.
set -eu
cd "$(dirname "$0")/.."
uv run --no-project --with resvg-py --with pillow --with fonttools --with uharfbuzz python assets/make_brand.py

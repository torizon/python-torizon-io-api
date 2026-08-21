#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

wget -O "$ROOT/torizon-2.0-openapi.yaml" https://app.torizon.io/api/docs-2.0/torizon-2.0-openapi.yaml
python3 "$ROOT/scripts/fix_openapi_spec.py" "$ROOT/torizon-2.0-openapi.yaml"

docker run --rm \
  -v "$ROOT:/local" \
  --user 1000:1000 \
  openapitools/openapi-generator-cli:latest \
  generate \
  -i /local/torizon-2.0-openapi.yaml \
  -g python \
  -o /local/generated \
  --additional-properties packageName=torizon_io_api \
  --additional-properties packageVersion=0.0.8 \
  --additional-properties projectName=phobos-torizon-io-api

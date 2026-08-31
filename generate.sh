#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

SPEC_URL="${SPEC_URL:-https://app.torizon.io/api/docs-2.0/torizon-2.0-openapi.yaml}"
GENERATOR_IMAGE="${GENERATOR_IMAGE:-openapitools/openapi-generator-cli:v7.20.0}"
VERSION="${VERSION:-$(sed -n 's/^version = "\(.*\)"/\1/p' generated/pyproject.toml | head -1)}"

curl -sSfL "$SPEC_URL" -o torizon-openapi.yaml

./normalize_spec.py torizon-openapi.yaml

rm -rf generated
docker run --rm \
    -v "$PWD:/local" \
    --user "$(id -u):$(id -g)" \
    "$GENERATOR_IMAGE" \
    generate -i /local/torizon-openapi.yaml -g python -o /local/generated \
    --additional-properties packageName=torizon_io_api \
    --additional-properties packageVersion="$VERSION" \
    --additional-properties projectName=torizon-io-api

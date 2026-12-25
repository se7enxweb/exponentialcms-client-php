#!/usr/bin/env bash
# Generates the client from schema/exponential-$CONTRACT.openapi.json with OpenAPI Generator (the pinned image below).
# Never edit the generated files: change the generator settings in openapi-generator.yaml and run this again.
set -euo pipefail
cd "$(dirname "$0")/.."
# CONTRACT=core|extended picks the kernel document (scripts/sync-contract.sh); default extended
CONTRACT=${CONTRACT:-extended}
case "$CONTRACT" in core|extended) ;; *) echo "FAIL CONTRACT=$CONTRACT: use core or extended" >&2; exit 1 ;; esac
IMAGE=docker.io/openapitools/openapi-generator-cli:v7.17.0
docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate --skip-validate-spec \
  -i "/w/schema/exponential-$CONTRACT.openapi.json" -g php -c /w/openapi-generator.yaml -o /w/.
# The generator writes a test stub only when the file does not exist yet, and only then lists it in
# .openapi-generator/FILES: the next regeneration keeps the stub and drops it from the list. The stubs are left
# out of the list, so every regeneration writes the same FILES.
sed -i -E '/^test\/(Api|Model)\/.+Test\.php$/d' .openapi-generator/FILES

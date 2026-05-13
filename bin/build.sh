#!/usr/bin/env bash
# Build dist/KREBOKS_SPAWNER.zip from the archive source tree.
# Usage: ./bin/build.sh  (run from repo root, or anywhere — finds repo root via git)
set -euo pipefail

repo_root="$(git rev-parse --show-toplevel 2>/dev/null || (cd "$(dirname "$0")/.." && pwd))"
cd "$repo_root"

out_dir="dist"
out_file="${out_dir}/KREBOKS_SPAWNER.zip"

# Validate manifest exists before zipping
if [[ ! -f manifest.json ]]; then
    echo "ERROR: manifest.json missing — are you in the right directory?" >&2
    exit 1
fi

mkdir -p "$out_dir"
rm -f "$out_file"

# Build the zip — exclude dist/, bin/, .git/, README at repo root
zip -r "$out_file" \
    manifest.json \
    locales.json \
    settings.json \
    branding/ \
    access/ \
    catalog/ \
    cms/ \
    payments/ \
    orders/ \
    integrations/ \
    images/ \
    -x '*.DS_Store' \
    > /dev/null

size_bytes=$(wc -c < "$out_file" | tr -d ' ')
echo "Built $out_file (${size_bytes} bytes)"
unzip -l "$out_file" | tail -5

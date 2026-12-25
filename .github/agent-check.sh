#!/usr/bin/env bash
# One offline named pre-PR check, the same locally (t3-route) and in .github/workflows/agent-check.yml.
# Runs offline check plus retain-package and worker_source tests; git-dependent inert-parser grep stays in ci.yml.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${#}:${1:-}" in
  1:check)
    npm ci --ignore-scripts --no-audit --no-fund
    npm run check
    node --test scripts/retain-package.test.mjs qualification/worker_source.test.mjs
    ;;
  *)
    echo "usage: agent-check.sh check" >&2
    exit 64
    ;;
esac

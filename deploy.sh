#!/usr/bin/env bash

# Deploy the Archival Web static site from the main branch.
set -euo pipefail

repository_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$repository_dir"

git fetch origin main
git switch main
git pull --ff-only origin main

node scripts/verify-static-site.mjs
docker compose -p archival-web-www -f docker/docker-compose.yml up -d --build --force-recreate
docker compose -p archival-web-www -f docker/docker-compose.yml ps

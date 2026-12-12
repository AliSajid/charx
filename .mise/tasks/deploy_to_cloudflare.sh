#!/usr/bin/env bash

# SPDX-FileCopyrightText: 2026 - Ali Sajid Imami
#
# SPDX-License-Identifier: Apache-2.0
# SPDX-License-Identifier: MIT

# [MISE] description="Build and deploy the docs site to Cloudflare Pages"
# [USAGE] flag "--branch <branch>" env="DEPLOY_BRANCH" required=#true help="Branch to deploy; the project's production branch becomes the production deployment, any other a preview"
# [USAGE] flag "--project-name <name>" env="CLOUDFLARE_PROJECT_NAME" default="charx-docs" help="Cloudflare Pages project name"
# [USAGE] flag "--account-id <id>" env="CLOUDFLARE_ACCOUNT_ID" required=#true help="Cloudflare account ID"

set -euo pipefail

log() { printf '[deploy_to_cloudflare] %s\n' "$*"; }
die() {
    printf '[deploy_to_cloudflare] ERROR: %s\n' "$*" >&2
    exit 1
}

command -v wrangler >/dev/null || die "missing required command: wrangler"

# The token is deliberately not a flag, so it never appears in the process list.
: "${CLOUDFLARE_API_TOKEN:?CLOUDFLARE_API_TOKEN must be set}"

# mise exposes parsed flags as usage_<name> (dashes become underscores).
branch="${usage_branch:?}"
project="${usage_project_name:?}"
export CLOUDFLARE_ACCOUNT_ID="${usage_account_id:?}"

WEB_DIR="website/charx-docs"

log "Building Astro docs site"
mise run docs-build

# Dirty means tracked files differ from HEAD. Untracked files (e.g. mise lock
# artifacts) are ignored so CI checkouts stay clean.
dirty=false
git diff --quiet HEAD || dirty=true

args=(
    --project-name="$project"
    --branch="$branch"
    --commit-dirty="$dirty"
)
if [[ -n "${GITHUB_SHA:-}" ]]; then
    args+=(--commit-hash="$GITHUB_SHA")
fi

log "Deploying to Cloudflare Pages project '$project' on branch '$branch'"
wrangler pages deploy "$WEB_DIR/dist" "${args[@]}"

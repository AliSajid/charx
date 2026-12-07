#!/usr/bin/env bash

# SPDX-FileCopyrightText: 2026 - Ali Sajid Imami
#
# SPDX-License-Identifier: Apache-2.0
# SPDX-License-Identifier: MIT

# [MISE] description="Build and deploy the docs site to Cloudflare Pages"
# [MISE] alias="docs"

set -euo pipefail

log() { printf '[deploy_to_cloudflare] %s\n' "$*"; }
die() { printf '[deploy_to_cloudflare] ERROR: %s\n' "$*" >&2; exit 1; }
require_cmd() { command -v "$1" >/dev/null 2>&1 || die "missing required command: $1"; }

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
	cat <<'EOF'
USAGE:
  CLOUDFLARE_API_TOKEN=<token> CLOUDFLARE_ACCOUNT_ID=<id> CLOUDFLARE_PROJECT_NAME=<name> DEPLOY_BRANCH=<branch> mise run deploy_to_cloudflare

Builds the Astro docs site in `website/charx-docs`, then runs `wrangler pages
deploy` against the generated `dist/` output. The deployment branch is taken
from DEPLOY_BRANCH; Cloudflare Pages treats the project's production branch as
the production deployment and every other branch as a preview deployment.
EOF
	exit 0
fi

if [[ "$#" -ne 0 ]]; then
	die "this task does not accept positional arguments"
fi

require_cmd pnpm
require_cmd wrangler

WEB_DIR="website/charx-docs"
[[ -f "$WEB_DIR/package.json" ]] || die "package.json not found in $WEB_DIR"

CLOUDFLARE_API_TOKEN=${CLOUDFLARE_API_TOKEN:-}
CLOUDFLARE_ACCOUNT_ID=${CLOUDFLARE_ACCOUNT_ID:-}
CLOUDFLARE_PROJECT_NAME=${CLOUDFLARE_PROJECT_NAME:-charx-docs}
DEPLOY_BRANCH=${DEPLOY_BRANCH:-}

[[ -n "$CLOUDFLARE_API_TOKEN" ]] || die "CLOUDFLARE_API_TOKEN must be set"
[[ -n "$CLOUDFLARE_ACCOUNT_ID" ]] || die "CLOUDFLARE_ACCOUNT_ID must be set"
[[ -n "$DEPLOY_BRANCH" ]] || die "DEPLOY_BRANCH must be set"

# Step 1: Build the Astro docs site
log "Building Astro docs site"
if [[ ! -d "$WEB_DIR/node_modules" ]]; then
	if [[ -f "$WEB_DIR/pnpm-lock.yaml" ]]; then
		pnpm --dir "$WEB_DIR" install --frozen-lockfile
	else
		pnpm --dir "$WEB_DIR" install
	fi
fi
pnpm --dir "$WEB_DIR" run build

# Step 2: Deploy to Cloudflare Pages
DEPLOY_ARGS=(
	--project-name="$CLOUDFLARE_PROJECT_NAME"
	--branch="$DEPLOY_BRANCH"
)

if [[ -n "${GITHUB_SHA:-}" ]]; then
	DEPLOY_ARGS+=(--commit-hash="$GITHUB_SHA")
fi

# Label the deployment dirty only when tracked files are modified. Untracked
# files (e.g. mise lock artifacts) are ignored so CI checkouts stay clean.
if git status --porcelain --untracked-files=no 2>/dev/null | grep -q .; then
	DEPLOY_ARGS+=(--commit-dirty=true)
else
	DEPLOY_ARGS+=(--commit-dirty=false)
fi

log "Deploying to Cloudflare Pages project '$CLOUDFLARE_PROJECT_NAME' on branch '$DEPLOY_BRANCH'"
wrangler pages deploy "$WEB_DIR/dist" "${DEPLOY_ARGS[@]}"

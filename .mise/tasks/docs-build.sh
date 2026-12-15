#!/usr/bin/env bash

# SPDX-FileCopyrightText: 2026 - Ali Sajid Imami
#
# SPDX-License-Identifier: Apache-2.0
# SPDX-License-Identifier: MIT

# [MISE] description="Build the Astro docs site"
# [MISE] alias="docs-build"

set -euo pipefail

log() { printf '[docs-build] %s\n' "$*"; }
die() { printf '[docs-build] ERROR: %s\n' "$*" >&2; exit 1; }
require_cmd() { command -v "$1" >/dev/null 2>&1 || die "missing required command: $1"; }

if [[ "$#" -ne 0 ]]; then
	die "this task does not accept positional arguments"
fi

require_cmd pnpm

WEB_DIR="website/charx-docs"
[[ -f "$WEB_DIR/package.json" ]] || die "package.json not found in $WEB_DIR"

if [[ ! -d "$WEB_DIR/node_modules" ]]; then
	log "Installing dependencies with pnpm"
	if [[ -f "$WEB_DIR/pnpm-lock.yaml" ]]; then
		pnpm --dir "$WEB_DIR" install --frozen-lockfile
	else
		pnpm --dir "$WEB_DIR" install
	fi
fi

log "Building Astro docs site"
pnpm --dir "$WEB_DIR" run build
log "Build completed; output in $WEB_DIR/dist"

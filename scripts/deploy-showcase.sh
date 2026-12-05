#!/usr/bin/env bash
# Deploy the showcase site to Cloudflare Pages via direct upload.
#
# Usage:
#   ./scripts/deploy-showcase.sh              # deploy composables.leitware.com
#
# Requires:
#   - CLOUDFLARE_ACCOUNT_ID and CLOUDFLARE_API_TOKEN env vars
#   - wrangler (npx wrangler)
#   - bun

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# There is one public gallery; Pages aliases redirect to the custom domain.
if [[ "$#" -ne 0 ]]; then
  echo "Usage: ./scripts/deploy-showcase.sh"
  exit 1
fi

# --- Require CF credentials ---
if [[ -z "${CLOUDFLARE_ACCOUNT_ID:-}" || -z "${CLOUDFLARE_API_TOKEN:-}" ]]; then
  echo "Error: CLOUDFLARE_ACCOUNT_ID and CLOUDFLARE_API_TOKEN must be set"
  exit 1
fi

export CLOUDFLARE_ACCOUNT_ID
export CLOUDFLARE_API_TOKEN

# --- Build ---
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Deploying: composables.leitware.com"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

echo "→ Building showcase..."
(cd "$ROOT_DIR" && bun run build:storybook)

echo ""
echo "→ Deploying to Cloudflare Pages..."
npx wrangler pages deploy "$ROOT_DIR/showcase/dist" \
  --project-name "composables-showcase" \
  --branch "main"

echo ""
echo "✓ composables-showcase deployed successfully"

echo "  Site: https://composables.leitware.com"
echo ""

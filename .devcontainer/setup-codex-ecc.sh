#!/usr/bin/env bash
set -euo pipefail

echo "==> Installing OpenAI Codex CLI"
npm install --global @openai/codex@latest

echo "==> Registering the official ECC marketplace"
codex plugin marketplace add affaan-m/ECC

echo "==> Installing the native ECC plugin"
codex plugin add ecc@ecc

echo "==> Listing installed Codex plugins"
codex plugin list --json

echo "==> Verifying ECC plugin cache references"
node scripts/codex/check-plugin-cache.js

echo
echo "ECC plugin files are installed in this Codespace."
echo "Codex account sign-in may still be required before using the agent."

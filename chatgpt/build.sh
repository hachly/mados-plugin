#!/usr/bin/env bash
# Builds dist/mados-chatgpt.zip for platform.openai.com/plugins: plugin.json, mcp.json, skills/ and assets/ at the ZIP root.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp "$root/chatgpt/plugin.json" "$root/chatgpt/mcp.json" "$work/"
cp -r "$root/plugins/mados/skills" "$work/skills"
mkdir -p "$work/assets" "$root/dist"
cp "$root/plugins/mados/.claude-plugin/icon.png" "$work/assets/logo.png"
rm -f "$root/dist/mados-chatgpt.zip"
(cd "$work" && zip -qr "$root/dist/mados-chatgpt.zip" .)
echo "$root/dist/mados-chatgpt.zip"

#!/bin/sh
# Builds the ZIP for the ChatGPT / Codex plugin directory (platform.openai.com/plugins).
# Portable Agent Plugins layout: plugin.json + mcp.json (with OAuth) at the root,
# plus the same skills and assets as the installable plugin in plugins/dbdraft.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
repo=$(dirname "$here")
out="$repo/dist"
stage=$(mktemp -d)
cp "$here/openai-directory/plugin.json" "$here/openai-directory/mcp.json" "$stage/"
cp -R "$repo/plugins/dbdraft/skills" "$repo/plugins/dbdraft/assets" "$repo/plugins/dbdraft/README.md" "$stage/"
rm -f "$stage/assets/logo.svg"
mkdir -p "$out"
version=$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1]))["version"])' "$stage/plugin.json")
zip_path="$out/dbdraft-openai-$version.zip"
rm -f "$zip_path"
(cd "$stage" && zip -qr "$zip_path" .)
rm -rf "$stage"
echo "$zip_path"

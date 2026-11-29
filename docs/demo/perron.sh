#!/usr/bin/env bash
# perron <tool> key=value ...: calls one Perron MCP tool over Streamable HTTP and prints its text result.
set -euo pipefail

tool=$1
shift
args=()
for pair in "$@"; do
    args+=(--tool-arg "$pair")
done

mcp-inspector --cli "${PERRON_URL:-http://mcp:8080/mcp}" --transport http \
    --method tools/call --tool-name "$tool" "${args[@]}" 2>/dev/null \
    | jq -r '.content[].text'

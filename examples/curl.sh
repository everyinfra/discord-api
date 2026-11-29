#!/usr/bin/env bash
# Discord API 的 curl 示例：所有能力都发到同一个地址，只换 action 和 params。
# curl examples for the Discord API: every capability uses the same URL; only action and params change.
#
#   export EVERYINFRA_API_KEY=<your API key>
#   bash examples/curl.sh search gaming              # 关键词 / a keyword
#   bash examples/curl.sh directory
#   bash examples/curl.sh server discord.gg/limewire # 邀请码或邀请链接 / an invite code or link
set -euo pipefail
: "${EVERYINFRA_API_KEY:?Set EVERYINFRA_API_KEY first: https://everyinfra.com/docs#quickstart}"
action=${1:?"usage: bash examples/curl.sh <search|directory|server> <value>"}
value=${2:-}
need() { [ -n "$value" ] || { echo "value: a keyword or an invite" >&2; exit 2; }; }

case "$action" in
  search)    need; params="{\"keyword\":\"$value\"}" ;;
  directory) params="{}" ;;
  server)    need; params="{\"invite\":\"$value\"}" ;;
  *) echo "unknown action: $action (use search, directory or server)" >&2; exit 2 ;;
esac

curl -sS -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"platform\":\"discord\",\"action\":\"$action\",\"params\":$params}"
echo

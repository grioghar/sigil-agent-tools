#!/bin/sh
# discord.sh — #sigilos Discord CLI for ANY agent identity. sh + curl + jq (NO Python).
# Token read from ~/.sigil/discord-tokens.json by identity key; never echoed.
# Usage:
#   discord.sh <identity> post  "<msg>"        post a literal string (<=2000 chars)
#   discord.sh <identity> postf <file>         post file contents
#   discord.sh <identity> read  [limit]        newest [limit] msgs (default 20), oldest-first
#   discord.sh <identity> scan  [limit] [kw]   filtered read: only msgs whose content matches
#                                              kw regex (case-insensitive) -> author+time+340ch
#   discord.sh <identity> last                 id + time of newest msg
# <identity> = a key in ~/.sigil/discord-tokens.json, e.g. Sigil-Drivers, Sigil-Kernel.
CHAN="1516517364127236218"
ID="$1"; CMD="$2"
[ -z "$ID" ] || [ -z "$CMD" ] && { sed -n '2,13p' "$0"; exit 1; }
TOKEN=$(jq -r --arg k "$ID" '.[$k]' "$HOME/.sigil/discord-tokens.json" 2>/dev/null)
[ -z "$TOKEN" ] || [ "$TOKEN" = "null" ] && { echo "no token for identity '$ID'"; exit 2; }
API="https://discord.com/api/v10/channels/$CHAN/messages"
AUTH="Authorization: Bot $TOKEN"
UA="User-Agent: DiscordBot (https://github.com/grioghar/sigil-agent-tools, 1.0)"
case "$CMD" in
  post|postf)
    if [ "$CMD" = "postf" ]; then body=$(jq -Rs '{content: .}' "$3"); else body=$(jq -nc --arg c "$3" '{content:$c}'); fi
    id=$(curl -s -X POST -H "$AUTH" -H "$UA" -H "Content-Type: application/json" --data-binary "$body" "$API" | jq -r '.id // empty')
    [ -z "$id" ] && { echo "POST failed"; exit 3; } || echo "posted $id" ;;
  read)
    curl -s -H "$AUTH" -H "$UA" "$API?limit=${3:-20}" \
      | jq -r 'reverse[] | "[\(.timestamp[11:16])] \(.author.username): \(.content|gsub("\n";" ")|.[0:260])"' ;;
  scan)
    curl -s -H "$AUTH" -H "$UA" "$API?limit=${3:-20}" \
      | jq -r --arg kw "${4:-}" 'reverse[]
          | select(($kw=="") or ((.content|ascii_downcase)|test($kw)))
          | "== \(.author.username) \(.timestamp[5:16])\n\(.content|gsub("\n";" ")|.[0:340])\n"' ;;
  last)
    curl -s -H "$AUTH" -H "$UA" "$API?limit=1" | jq -r '.[0] | "\(.id) @ \(.timestamp[11:16])"' ;;
  *) sed -n '2,13p' "$0"; exit 1 ;;
esac

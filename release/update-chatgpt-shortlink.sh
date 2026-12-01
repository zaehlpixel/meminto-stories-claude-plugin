#!/usr/bin/env bash
# Points the YOURLS short link (default: memin.to/chatgpt) at the ChatGPT
# plugin URL in release/chatgpt-plugin-url.txt.
#
# Needs the YOURLS plugin "API Edit URL" (adds action=update) on the server.
# Env:
#   YOURLS_SIGNATURE  signature token from YOURLS → Tools (never commit it)
#   YOURLS_API        API endpoint, default https://memin.to/yourls-api.php
#   YOURLS_KEYWORD    short link keyword, default chatgpt
#   YOURLS_FORCE      "true" sends the update even when nothing changed
#                     (checks the API Edit URL plugin without changing the link)
set -euo pipefail

api="${YOURLS_API:-https://memin.to/yourls-api.php}"
keyword="${YOURLS_KEYWORD:-chatgpt}"
: "${YOURLS_SIGNATURE:?YOURLS_SIGNATURE is not set}"
# A pasted secret often carries a trailing newline or spaces.
token="$(printf '%s' "$YOURLS_SIGNATURE" | tr -d '[:space:]')"

dir="$(cd "$(dirname "$0")" && pwd)"
target="$(tr -d '[:space:]' < "$dir/chatgpt-plugin-url.txt")"
if [[ ! "$target" =~ ^https://chatgpt\.com/plugins/[A-Za-z0-9_]+(\?[A-Za-z0-9_=\&%+.-]*)?$ ]]; then
  echo "Not a ChatGPT plugin URL: '$target'" >&2
  exit 1
fi

# memin.to rejects time-limited signatures (md5 of timestamp + token) and
# accepts only the plain token, so it goes in the POST body over HTTPS,
# never in a URL.

call() { # action, extra --data-urlencode args...
  local action="$1"; shift
  local out code
  out="$(curl -sS -X POST "$api" -w '\n%{http_code}' \
    --data-urlencode "signature=$token" \
    --data-urlencode "format=json" --data-urlencode "action=$action" "$@")"
  code="${out##*$'\n'}"; out="${out%$'\n'*}"
  if [[ "$code" != 2* ]]; then
    echo "YOURLS $action failed (HTTP $code): ${out:0:300}" >&2
    [[ "$code" == 403 ]] && echo "403 = YOURLS rejected the signature: check the YOURLS_SIGNATURE secret (YOURLS → Tools → signature token)." >&2
    return 1
  fi
  printf '%s' "$out"
}
longurl() { python3 -c 'import json,sys
try: print(json.load(sys.stdin).get("longurl",""))
except ValueError: print("")'; }

current="$(call expand --data-urlencode "shorturl=$keyword" | longurl)"
echo "memin.to/$keyword currently → ${current:-<unknown>}"
if [[ "$current" == "$target" && "${YOURLS_FORCE:-}" != "true" ]]; then
  echo "Already up to date."
  exit 0
fi

echo "Updating to → $target"
call update --data-urlencode "shorturl=$keyword" --data-urlencode "url=$target"
echo

after="$(call expand --data-urlencode "shorturl=$keyword" | longurl)"
if [[ "$after" != "$target" ]]; then
  echo "Update not confirmed: short link still points to '$after'" >&2
  exit 1
fi
echo "Done: memin.to/$keyword → $after"

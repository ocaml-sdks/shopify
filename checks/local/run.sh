#!/bin/sh
# checks/local/run.sh [PORT]: queries, a throttled query, bulk queries,
# a bulk mutation and the Storefront API's queries through the Lwt,
# Eio and Async runners, against
# server.py, a local stand-in for a shop. Each runner's output must be expected.txt.
set -eu
cd "$(dirname "$0")/../.."
PORT=${1:-8791}
dune build ./checks/local/check_lwt.exe ./checks/local/check_eio.exe ./checks/local/check_async.exe
TMP=$(mktemp -d)
python3 checks/local/server.py "$PORT" > "$TMP/server.log" 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null || true; rm -rf "$TMP"' EXIT INT TERM
sleep 1
# A stand-in that could not start, such as when another holds the
# port, has exited: the checks would reach that other one.
if ! kill -0 "$SERVER" 2>/dev/null; then
  echo "the stand-in did not start: is port $PORT taken?" >&2
  cat "$TMP/server.log" >&2
  exit 1
fi
export SHOPIFY_BASE_URL="http://127.0.0.1:$PORT/admin/api/2026-10" SHOPIFY_ACCESS_TOKEN=test
export SHOPIFY_CHECK_SERVER="http://127.0.0.1:$PORT"
export SHOPIFY_STOREFRONT_BASE_URL="http://127.0.0.1:$PORT/api/2026-10"
for v in lwt eio async; do
  echo "== $v"
  ./_build/default/checks/local/check_$v.exe > "$TMP/$v.txt"
  cat "$TMP/$v.txt"
  diff checks/local/expected.txt "$TMP/$v.txt"
done
echo "expected output: lwt eio async"

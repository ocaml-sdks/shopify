#!/bin/sh
# Sends each query of cost.exe to the public proxy of Shopify's
# documentation, and prints its estimated cost beside the requested cost
# that Shopify reports. Run from the repository's root.
set -eu
dune build ./checks/proxy/cost.exe
proxy=https://shopify.dev/admin-graphql-direct-proxy/2026-10
./_build/default/checks/proxy/cost.exe | while IFS="$(printf '\t')" read -r name estimate body; do
  reported=$(curl -sS -X POST -H 'Content-Type: application/json' --data "$body" "$proxy" |
    python3 -c 'import json, sys; d = json.load(sys.stdin); print(d.get("extensions", {}).get("cost", {}).get("requestedQueryCost", d.get("errors")))')
  echo "$name: estimated $estimate, reported $reported"
done

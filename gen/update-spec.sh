#!/bin/sh
# gen/update-spec.sh [VERSION]: fetch the schema of Shopify's Admin API at
# VERSION (such as 2027-01; by default the one gen/spec/VERSION names)
# into gen/spec/admin.json, regenerate the bindings (gen/gen-api.sh), and
# record the version, the schema's SHA-256 and the day in
# gen/spec/VERSION. Review the changes with git diff, then commit
# gen/spec, graphql/ and api/version.ml together.
#
# Shopify publishes a version each quarter, and supports each for a year
# at least. Moving to a newer one changes the version in each request's
# URL, which is a decision to take by hand.
#
# The schema comes from shopify.dev's proxy for its GraphiQL explorer,
# which needs no store and no token.
set -eu
cd "$(dirname "$0")/.."
VERSION=${1:-$(awk '$1 == "admin" { print $2 }' gen/spec/VERSION)}
case "$VERSION" in
  [0-9][0-9][0-9][0-9]-[0-9][0-9]) ;;
  *) echo "not a version: $VERSION" >&2; exit 1 ;;
esac
TMP=$(mktemp)
trap 'rm -f "$TMP"' EXIT INT TERM
curl -sfS -X POST -H 'Content-Type: application/json' --data @gen/introspection.json \
  "https://shopify.dev/admin-graphql-direct-proxy/$VERSION" -o "$TMP"
grep -q '"__schema"' "$TMP" || { echo "no schema in the answer" >&2; exit 1; }
mv "$TMP" gen/spec/admin.json
SHA=$(sha256sum gen/spec/admin.json 2>/dev/null || shasum -a 256 gen/spec/admin.json)
echo "admin $VERSION ${SHA%% *} $(date -u +%Y-%m-%d)" > gen/spec/VERSION
gen/gen-api.sh

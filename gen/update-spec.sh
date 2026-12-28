#!/bin/sh
# gen/update-spec.sh [VERSION]: fetch the schemas of Shopify's Admin and
# Storefront APIs at VERSION (such as 2027-01; by default the one
# gen/spec/VERSION names) into gen/spec/admin.json and
# gen/spec/storefront.json, regenerate the bindings (gen/gen-api.sh), and
# record the version, each schema's SHA-256 and the day in
# gen/spec/VERSION. It prints what changed in the interfaces of
# graphql/ and storefront/ (openapi-gen-diff, from openapi-gen), ending
# with a line "API: ..." of totals. Review the changes with git diff,
# then commit gen/spec, graphql/, storefront/ and api/version.ml
# together.
#
# Shopify publishes a version each quarter, and supports each for a year
# at least. Moving to a newer one changes the version in each request's
# URL, which is a decision to take by hand.
#
# The schemas come from shopify.dev's proxies for its GraphiQL explorers,
# which need no store and no token. gen/introspection.json asks for
# isOneOf, so that the generator knows the @oneOf input objects.
set -eu
cd "$(dirname "$0")/.."
VERSION=${1:-$(awk '$1 == "admin" { print $2 }' gen/spec/VERSION)}
case "$VERSION" in
  [0-9][0-9][0-9][0-9]-[0-9][0-9]) ;;
  *) echo "not a version: $VERSION" >&2; exit 1 ;;
esac
TMP=$(mktemp)
OLD=$(mktemp -d)
trap 'rm -rf "$TMP" "$TMP.version" "$OLD"' EXIT INT TERM
DAY=$(date -u +%Y-%m-%d)
: > "$TMP.version"
for API in admin storefront; do
  curl -sfS -X POST -H 'Content-Type: application/json' --data @gen/introspection.json \
    "https://shopify.dev/$API-graphql-direct-proxy/$VERSION" -o "$TMP"
  grep -q '"__schema"' "$TMP" || { echo "$API: no schema in the answer" >&2; exit 1; }
  # The proxies answer some queries on one line and others indented: an
  # indentation of our own keeps the diffs of the schemas readable.
  python3 -m json.tool --indent 1 --no-ensure-ascii "$TMP" gen/spec/$API.json
  rm -f "$TMP"
  SHA=$(sha256sum gen/spec/$API.json 2>/dev/null || shasum -a 256 gen/spec/$API.json)
  echo "$API $VERSION ${SHA%% *} $DAY" >> "$TMP.version"
done
mv "$TMP.version" gen/spec/VERSION
mkdir "$OLD/old" "$OLD/new"
cp -r graphql storefront "$OLD/old"
gen/gen-api.sh
cp -r graphql storefront "$OLD/new"
# openapi-gen-diff: from a checkout linked as openapi-gen (see
# README.md), or else installed.
if [ -d openapi-gen/gen/diff ]; then
  dune build ./openapi-gen/gen/diff/openapi_gen_diff.exe
  DIFF=./_build/default/openapi-gen/gen/diff/openapi_gen_diff.exe
else
  DIFF=openapi-gen-diff
fi
"$DIFF" -name API "$OLD/old" "$OLD/new"

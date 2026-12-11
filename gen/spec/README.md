# The schema

`admin.json` is the schema of Shopify's GraphQL Admin API, and
`storefront.json` that of its Storefront API, at the version that
`VERSION` names, as an introspection query (`../introspection.json`)
returns them from shopify.dev's proxies for its GraphiQL explorers,
unmodified. `VERSION` also has their SHA-256 and the day each was
fetched. `../update-spec.sh` fetches them again.

The schemas and their descriptions, which the bindings in `graphql/` and
`storefront/` copy
as their documentation, are Shopify's. This repository's licence does
not cover them.

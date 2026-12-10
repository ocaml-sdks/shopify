# The schema

`admin.json` is the schema of Shopify's GraphQL Admin API, at the version
that `VERSION` names, as an introspection query (`../introspection.json`)
returns it from shopify.dev's proxy for its GraphiQL explorer, unmodified.
`VERSION` also has its SHA-256 and the day it was fetched.
`../update-spec.sh` fetches it again.

The schema and its descriptions, which the bindings in `graphql/` copy
as their documentation, are Shopify's. This repository's licence does
not cover them.

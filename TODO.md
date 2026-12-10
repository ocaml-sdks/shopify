# To do

- A throttled query has not been seen on a real shop. The live check
  (`checks/live`) passed on a development store, with queries, pages and
  a bulk query, but none was throttled. The stand-in of `checks/local`
  assumes the throttled answer's status and body, which Shopify's
  documentation does not show.
- `Client.from_env` reads only `SHOPIFY_ACCESS_TOKEN`; it could read an
  app's `SHOPIFY_CLIENT_ID` and `SHOPIFY_CLIENT_SECRET` too, as the live
  check does, if openapi-gen's environment settings took a credentials
  provider.
- A refused grant has not been seen from a real shop: the stand-in's
  answer to a wrong secret is assumed. The live check passed with an
  app's tokens on a development store.
- Bulk mutations (`bulkOperationRunMutation`) are bound, but nothing
  helps with them: they need their input uploaded first, as a file of
  JSON Lines, through `stagedUploadsCreate`.
- A client without `SHOPIFY_SHOP` fails with openapi-gen's message about
  a missing base URL, which does not name the variable.
- Webhooks: the subscriptions are bound, but nothing checks the
  signature of a webhook's request (`X-Shopify-Hmac-Sha256`) or decodes
  its payload.
- The Storefront API, another GraphQL API, with its own schema and
  tokens, is not bound.
- Release 0.1.0, after openapi-gen's and graphql-gen's.

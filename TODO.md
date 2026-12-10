# To do

- A throttled query has not been seen on a real shop. The live check
  (`checks/live`) passed on a development store, with queries, pages and
  a bulk query, but none was throttled. The stand-in of `checks/local`
  assumes the throttled answer's status and body, which Shopify's
  documentation does not show.
- A refused grant has not been seen from a real shop: the stand-in's
  answer to a wrong secret is assumed. The live check passed with an
  app's tokens on a development store.
- Bulk mutations have not been run on a real shop: `checks/local`'s
  stand-in follows Shopify's guide, and assumes the answers of Google's
  storage to the upload, which the guide does not show.
- A client made with `Client.from_env`, rather than the runners'
  `from_env`, without `SHOPIFY_SHOP`, still fails with openapi-gen's
  message about a missing base URL, which does not name the variable.
- Webhooks: nothing decodes the payloads of other topics than the
  privacy webhooks, whose JSON follows the REST API's resources rather
  than the GraphQL types. Not checked against a real delivery: the
  signature's test vector comes from Python's `hmac`, as Shopify's
  documentation gives none, and the payloads are its documentation's.
- The Storefront API, another GraphQL API, with its own schema and
  tokens, is not bound.
- Release 0.1.0, after openapi-gen's and graphql-gen's.

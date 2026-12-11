# To do

- Webhooks: not checked against a real delivery, which needs a public
  endpoint. The signature's test vector comes from Python's `hmac`, as
  Shopify's documentation gives none, and the payloads of the tests are
  trimmed from its sample payloads for 2026-10. `Webhook.Event` reads
  orders, products, customers and `app/uninstalled`; other topics
  (fulfillments, inventory, refunds, ...) need a codec of one's own.
- The Storefront API, another GraphQL API, with its own schema and
  tokens, is not bound.
- Release 0.1.0, after openapi-gen's and graphql-gen's.

# To do

- Webhooks: not checked against a real delivery, which needs a public
  endpoint. The signature's test vector comes from Python's `hmac`, as
  Shopify's documentation gives none, and the payloads of the tests are
  trimmed from its sample payloads for 2026-10. `Webhook.Event` reads
  orders, products, customers and `app/uninstalled`; other topics
  (fulfillments, inventory, refunds, ...) need a codec of one's own.
- The Storefront API: `checks/live/storefront.exe` ran against a development
  store on 2026-12-11: refused without a token, since its online store
  has a password; with a private token of the Headless channel, the
  shop's currency and every page of its products. With a market for the
  United States, `@inContext(country: US)` gave prices in dollars, and
  Japan, without a market, the shop's euros. Not checked with a public
  token, nor with the buyer's IP address.
- Release 0.1.0, after openapi-gen's and graphql-gen's.
- The wait after a throttled query: `Shopify_api.classify` computes it
  from the cost that the response reports (`Cost.wait`), because
  openapi-gen 0.1.0's GraphQL rate-limit rules do not. openapi-gen's
  main branch does (`Retry.graphql_rate_limits`, commit 313d965): once
  the SDK depends on a release that has it, `classify` can be
  `Graphql_select_openapi.classify` alone, and the checks of the wait
  move with it.

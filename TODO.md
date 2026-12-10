# To do

- The live check (`checks/live`) has not been run yet: it needs a shop,
  such as a development store, and an access token. The stand-in of
  `checks/local` follows Shopify's documentation where it shows the
  answers; a throttled query's status and body, which it does not show,
  are assumed, and would be best seen once on a real shop.
- Tokens from an app's client ID and secret. A Dev Dashboard app gets
  its token with a client credentials grant
  (`POST https://SHOP.myshopify.com/admin/oauth/access_token`), and the
  token lasts 24 hours, without a refresh token: the client could fetch
  it and fetch a new one before it expires. openapi-oauth2 has no such
  grant yet, and its `credentials` sends a bearer token, where Shopify
  wants `X-Shopify-Access-Token`.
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

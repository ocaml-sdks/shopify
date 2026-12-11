(** The object type [CustomerAccessToken].

A unique authentication token that identifies a logged-in customer and authorizes modifications to the {{:https://shopify.dev/docs/api/storefront/current/objects/Customer} [Customer]} object. The token is required for customer-specific operations like updating profile information or managing addresses.

Tokens have an expiration date and must be renewed using {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenRenew} [customerAccessTokenRenew]} before they expire. Create tokens with {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreate} [customerAccessTokenCreate]} using legacy customer account authentication (email and password), or with {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreateWithMultipass} [customerAccessTokenCreateWithMultipass]} for single sign-on flows. *)

open Graphql_select

type t = Types.customer_access_token

(** The customer’s access token. *)
let access_token : (string, t) Selection.t =
  Field.scalar "accessToken" "String" Field.(non_null named) Jsont.string

(** The date and time when the customer access token expires. *)
let expires_at : (Ptime.t, t) Selection.t =
  Field.scalar "expiresAt" "DateTime" Field.(non_null named) Scalar.date_time

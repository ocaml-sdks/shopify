(** The input object [CustomerAccessTokenCreateInput].

The input fields for authenticating a customer with email and password. Used by the {{:https://shopify.dev/docs/api/storefront/current/mutations/customerAccessTokenCreate} [customerAccessTokenCreate]} mutation to generate a {{:https://shopify.dev/docs/api/storefront/current/objects/CustomerAccessToken} [CustomerAccessToken]}, which is required to read or modify customer data. *)

open Graphql_select

type t = Types.customer_access_token_create_input

(** [make ()] is the input object with the fields given.

{ul
 {- [email]: The email associated to the customer.}
 {- [password]: The login password to be used by the customer.}} *)
let make ~email ~password () : t =
  Input.make
    [
      Input.field "email" Jsont.string email;
      Input.field "password" Jsont.string password;
    ]

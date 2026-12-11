(** The object type [Attribute].

A custom key-value pair for storing additional information on {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} carts}, {{:https://shopify.dev/docs/api/storefront/current/objects/CartLine} cart lines}, {{:https://shopify.dev/docs/api/storefront/current/objects/Order} orders}, and {{:https://shopify.dev/docs/api/storefront/current/objects/OrderLineItem} order line items}. Common uses include gift wrapping requests, customer notes, and tracking whether a customer is a first-time buyer.

Attributes set on a cart carry over to the resulting order after checkout. Use the {{:https://shopify.dev/docs/api/storefront/current/mutations/cartAttributesUpdate} [cartAttributesUpdate]} mutation to add or modify cart attributes. For a step-by-step guide, see {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/cart/manage} managing carts with the Storefront API}. *)

open Graphql_select

type t = Types.attribute

(** The key or name of the attribute. For example, ["customersFirstOrder"]. *)
let key : (string, t) Selection.t =
  Field.scalar "key" "String" Field.(non_null named) Jsont.string

(** The value of the attribute. For example, ["true"]. *)
let value : (string option, t) Selection.t =
  Field.scalar "value" "String" Field.named Jsont.string

(** The input object [AttributeInput].

A custom key-value pair that stores additional information on a {{:https://shopify.dev/docs/api/storefront/current/objects/Cart} cart} or {{:https://shopify.dev/docs/api/storefront/current/objects/CartLine} cart line}. Attributes capture additional information like gift messages, special instructions, or custom order details. Learn more about {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/cart/manage} managing carts with the Storefront API}. *)

open Graphql_select

type t = Types.attribute_input

(** [make ()] is the input object with the fields given.

{ul
 {- [key]: Key or name of the attribute.}
 {- [value]: Value of the attribute.}} *)
let make ~key ~value () : t =
  Input.make
    [
      Input.field "key" Jsont.string key; Input.field "value" Jsont.string value;
    ]

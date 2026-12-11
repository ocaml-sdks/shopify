(** The input object [CartInputMetafieldInput].

The input fields for a cart metafield value to set.

Cart metafields will be copied to order metafields at order creation time if there is a matching order metafield definition with the {{:https://shopify.dev/docs/apps/build/metafields/use-metafield-capabilities#cart-to-order-copyable} [cart to order copyable]} capability enabled. *)

open Graphql_select

type t = Types.cart_input_metafield_input

(** [make ()] is the input object with the fields given.

{ul
 {- [key]: The key name of the metafield.}
 {- [value]: The data to store in the cart metafield. The data is always stored as a string, regardless of the metafield's type.}
 {- [type_]: The type of data that the cart metafield stores. The type of data must be a {{:https://shopify.dev/apps/metafields/types} supported type}.}} *)
let make ~key ~value ~type_ () : t =
  Input.make
    [
      Input.field "key" Jsont.string key;
      Input.field "value" Jsont.string value;
      Input.field "type" Jsont.string type_;
    ]

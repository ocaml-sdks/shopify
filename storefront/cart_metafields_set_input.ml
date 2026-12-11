(** The input object [CartMetafieldsSetInput].

The input fields for a cart metafield value to set. *)

open Graphql_select

type t = Types.cart_metafields_set_input

(** [make ()] is the input object with the fields given.

{ul
 {- [owner_id]: The ID of the cart resource.}
 {- [key]: The key name of the cart metafield. This can either be a composite key ([namespace.key]) or a simple key that relies on the default app-reserved namespace.}
 {- [value]: The data to store in the cart metafield. The data is always stored as a string, regardless of the metafield's type.}
 {- [type_]: The type of data that the cart metafield stores. The type of data must be a {{:https://shopify.dev/apps/metafields/types} supported type}.}} *)
let make ~owner_id ~key ~value ~type_ () : t =
  Input.make
    [
      Input.field "ownerId" Id.jsont owner_id;
      Input.field "key" Jsont.string key;
      Input.field "value" Jsont.string value;
      Input.field "type" Jsont.string type_;
    ]

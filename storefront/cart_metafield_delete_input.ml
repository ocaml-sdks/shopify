(** The input object [CartMetafieldDeleteInput].

The input fields to delete a cart metafield. *)

open Graphql_select

type t = Types.cart_metafield_delete_input

(** [make ()] is the input object with the fields given.

{ul
 {- [owner_id]: The ID of the cart resource.}
 {- [key]: The key name of the cart metafield. Can either be a composite key ([namespace.key]) or a simple key that relies on the default app-reserved namespace.}} *)
let make ~owner_id ~key () : t =
  Input.make
    [
      Input.field "ownerId" Id.jsont owner_id;
      Input.field "key" Jsont.string key;
    ]

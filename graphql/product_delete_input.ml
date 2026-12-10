(** The input object [ProductDeleteInput].

The input fields for specifying the product to delete. *)

open Graphql_select

type t = Types.product_delete_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the product.}} *)
let make ~id () : t = Input.make [ Input.field "id" Id.jsont id ]

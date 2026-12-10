(** The input object [OrderCloseInput].

The input fields for specifying an open order to close. *)

open Graphql_select

type t = Types.order_close_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the order to close.}} *)
let make ~id () : t = Input.make [ Input.field "id" Id.jsont id ]

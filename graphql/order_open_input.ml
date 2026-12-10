(** The input object [OrderOpenInput].

The input fields for specifying a closed order to open. *)

open Graphql_select

type t = Types.order_open_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the order to open.}} *)
let make ~id () : t = Input.make [ Input.field "id" Id.jsont id ]

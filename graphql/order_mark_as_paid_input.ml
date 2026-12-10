(** The input object [OrderMarkAsPaidInput].

The input fields for specifying the order to mark as paid. *)

open Graphql_select

type t = Types.order_mark_as_paid_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the order to mark as paid.}} *)
let make ~id () : t = Input.make [ Input.field "id" Id.jsont id ]

(** The input object [CustomerDeleteInput].

The input fields to delete a customer. *)

open Graphql_select

type t = Types.customer_delete_input

(** [make ()] is the input object with the fields given.

{ul
 {- [id]: The ID of the customer to delete.}} *)
let make ~id () : t = Input.make [ Input.field "id" Id.jsont id ]

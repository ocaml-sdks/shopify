(** The input object [CartLineParentInput].

The parent line item of the cart line. *)

open Graphql_select

type t = Types.cart_line_parent_input

(** [make ()] is the input object with the fields given.

{ul
 {- [line_id]: The id of the parent line item.}
 {- [merchandise_id]: The ID of the parent line merchandise.}} *)
let make ?line_id ?merchandise_id () : t =
  Input.make
    [
      Input.opt "lineId" Id.jsont line_id;
      Input.opt "merchandiseId" Id.jsont merchandise_id;
    ]

(** [clear_line_id t] is [t] with [lineId] set to [null]. *)
let clear_line_id (t : t) : t = Input.clear "lineId" t

(** [clear_merchandise_id t] is [t] with [merchandiseId] set to [null]. *)
let clear_merchandise_id (t : t) : t = Input.clear "merchandiseId" t

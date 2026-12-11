(** The input object [CartLineParentInput], which takes exactly one of its fields (@oneOf): a function for each builds it.

The parent line item of the cart line. *)

open Graphql_select

type t = Types.cart_line_parent_input

(** [line_id v] is the input object whose one field is [lineId], set to [v].

The id of the parent line item. *)
let line_id (v : _ Id.t) : t = Input.make [ Input.field "lineId" Id.jsont v ]

(** [merchandise_id v] is the input object whose one field is [merchandiseId], set to [v].

The ID of the parent line merchandise. *)
let merchandise_id (v : _ Id.t) : t =
  Input.make [ Input.field "merchandiseId" Id.jsont v ]

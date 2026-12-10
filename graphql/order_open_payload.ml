(** The object type [OrderOpenPayload].

Return type for [orderOpen] mutation. *)

open Graphql_select

type t = Types.order_open_payload

(** The opened order. *)
let order (sel : ('a, Types.order) Selection.t) : ('a option, t) Selection.t =
  Field.obj "order" "Order" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

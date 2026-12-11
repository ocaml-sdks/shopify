(** The object type [CartStatusNotReady].

Cart is not ready for payment update and completion. *)

open Graphql_select

type t = Types.cart_status_not_ready

(** The result of cart preparation for completion. *)
let cart (sel : ('a, Types.cart) Selection.t) : ('a option, t) Selection.t =
  Field.obj "cart" "Cart" Field.named sel

(** The list of errors that caused the cart to not be ready for payment update and completion. *)
let errors (sel : ('a, Types.cart_operation_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "errors" "CartOperationError"
    Field.(non_null (list (non_null named)))
    sel

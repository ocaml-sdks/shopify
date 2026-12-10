(** The object type [OrderCancelUserError].

Errors related to order cancellation. *)

open Graphql_select

type t = Types.order_cancel_user_error

(** The error code. *)
let code : (Types.order_cancel_user_error_code option, t) Selection.t =
  Field.scalar "code" "OrderCancelUserErrorCode" Field.named
    Order_cancel_user_error_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

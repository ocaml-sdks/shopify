(** The object type [CartOperationError].

An error occurred during the cart operation. *)

open Graphql_select

type t = Types.cart_operation_error

(** The error code. *)
let code : (string, t) Selection.t =
  Field.scalar "code" "String" Field.(non_null named) Jsont.string

(** The error message. *)
let message : (string option, t) Selection.t =
  Field.scalar "message" "String" Field.named Jsont.string

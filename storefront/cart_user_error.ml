(** The object type [CartUserError].

Represents an error that happens during execution of a cart mutation. *)

open Graphql_select

type t = Types.cart_user_error

(** The error code. *)
let code : (Types.cart_error_code option, t) Selection.t =
  Field.scalar "code" "CartErrorCode" Field.named Cart_error_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

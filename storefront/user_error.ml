(** The object type [UserError].

Represents an error in the input of a mutation. *)

open Graphql_select

type t = Types.user_error

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

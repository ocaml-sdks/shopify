(** The object type [CompletionError].

An error that occurred during a cart completion attempt. *)

open Graphql_select

type t = Types.completion_error

(** The error code. *)
let code : (Types.completion_error_code, t) Selection.t =
  Field.scalar "code" "CompletionErrorCode"
    Field.(non_null named)
    Completion_error_code.jsont

(** The error message. *)
let message : (string option, t) Selection.t =
  Field.scalar "message" "String" Field.named Jsont.string

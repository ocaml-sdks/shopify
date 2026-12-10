(** The object type [BulkMutationUserError].

Represents an error that happens during execution of a bulk mutation. *)

open Graphql_select

type t = Types.bulk_mutation_user_error

(** The error code. *)
let code : (Types.bulk_mutation_error_code option, t) Selection.t =
  Field.scalar "code" "BulkMutationErrorCode" Field.named
    Bulk_mutation_error_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

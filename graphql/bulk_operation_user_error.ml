(** The object type [BulkOperationUserError].

An error in the input of a mutation. Mutations return [UserError] objects to indicate validation failures, such as invalid field values or business logic violations, that prevent the operation from completing. *)

open Graphql_select

type t = Types.bulk_operation_user_error

(** The error code. *)
let code : (Types.bulk_operation_user_error_code option, t) Selection.t =
  Field.scalar "code" "BulkOperationUserErrorCode" Field.named
    Bulk_operation_user_error_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

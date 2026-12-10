(** The object type [BulkOperationCancelPayload].

Return type for [bulkOperationCancel] mutation. *)

open Graphql_select

type t = Types.bulk_operation_cancel_payload

(** The bulk operation to be canceled. *)
let bulk_operation (sel : ('a, Types.bulk_operation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "bulkOperation" "BulkOperation" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

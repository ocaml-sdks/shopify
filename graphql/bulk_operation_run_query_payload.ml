(** The object type [BulkOperationRunQueryPayload].

Return type for [bulkOperationRunQuery] mutation. *)

open Graphql_select

type t = Types.bulk_operation_run_query_payload

(** The newly created bulk operation. *)
let bulk_operation (sel : ('a, Types.bulk_operation) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "bulkOperation" "BulkOperation" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.bulk_operation_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "BulkOperationUserError"
    Field.(non_null (list (non_null named)))
    sel

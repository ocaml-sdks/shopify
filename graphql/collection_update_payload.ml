(** The object type [CollectionUpdatePayload].

Return type for [collectionUpdate] mutation. *)

open Graphql_select

type t = Types.collection_update_payload

(** The updated collection. *)
let collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "collection" "Collection" Field.named sel

(** The asynchronous job updating the products based on the new rule set. *)
let job (sel : ('a, Types.job) Selection.t) : ('a option, t) Selection.t =
  Field.obj "job" "Job" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

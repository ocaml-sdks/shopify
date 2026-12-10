(** The object type [CollectionCreatePayload].

Return type for [collectionCreate] mutation. *)

open Graphql_select

type t = Types.collection_create_payload

(** The collection that has been created. *)
let collection (sel : ('a, Types.collection) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "collection" "Collection" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

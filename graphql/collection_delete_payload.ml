(** The object type [CollectionDeletePayload].

Return type for [collectionDelete] mutation. *)

open Graphql_select

type t = Types.collection_delete_payload

(** The ID of the collection that was deleted. Returns [null] if the collection doesn't exist. *)
let deleted_collection_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "deletedCollectionId" "ID" Field.named Id.jsont

(** The shop associated with the collection. *)
let shop (sel : ('a, Types.shop) Selection.t) : ('a, t) Selection.t =
  Field.obj "shop" "Shop" Field.(non_null named) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

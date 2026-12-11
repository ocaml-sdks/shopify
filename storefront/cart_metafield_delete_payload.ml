(** The object type [CartMetafieldDeletePayload].

Return type for [cartMetafieldDelete] mutation. *)

open Graphql_select

type t = Types.cart_metafield_delete_payload

(** The ID of the deleted cart metafield. *)
let deleted_id : (Types.any Id.t option, t) Selection.t =
  Field.scalar "deletedId" "ID" Field.named Id.jsont

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.metafield_delete_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "MetafieldDeleteUserError"
    Field.(non_null (list (non_null named)))
    sel

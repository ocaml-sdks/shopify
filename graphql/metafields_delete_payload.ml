(** The object type [MetafieldsDeletePayload].

Return type for [metafieldsDelete] mutation. *)

open Graphql_select

type t = Types.metafields_delete_payload

(** List of metafield identifiers that were deleted, null if the corresponding metafield isn't found. *)
let deleted_metafields (sel : ('a, Types.metafield_identifier) Selection.t) :
    ('a option list option, t) Selection.t =
  Field.obj "deletedMetafields" "MetafieldIdentifier" Field.(list named) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

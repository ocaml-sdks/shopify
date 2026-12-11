(** The object type [CartMetafieldsSetPayload].

Return type for [cartMetafieldsSet] mutation. *)

open Graphql_select

type t = Types.cart_metafields_set_payload

(** The list of cart metafields that were set. *)
let metafields (sel : ('a, Types.metafield) Selection.t) :
    ('a list option, t) Selection.t =
  Field.obj "metafields" "Metafield" Field.(list (non_null named)) sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.metafields_set_user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "MetafieldsSetUserError"
    Field.(non_null (list (non_null named)))
    sel

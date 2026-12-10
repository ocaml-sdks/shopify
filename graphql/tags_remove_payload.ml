(** The object type [TagsRemovePayload].

Return type for [tagsRemove] mutation. *)

open Graphql_select

type t = Types.tags_remove_payload

(** The object that was updated. *)
let node (sel : ('a, Types.node) Selection.t) : ('a option, t) Selection.t =
  Field.obj "node" "Node" Field.named sel

(** The list of errors that occurred from executing the mutation. *)
let user_errors (sel : ('a, Types.user_error) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "userErrors" "UserError"
    Field.(non_null (list (non_null named)))
    sel

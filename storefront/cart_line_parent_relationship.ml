(** The object type [CartLineParentRelationship].

Represents the parent relationship of a cart line. *)

open Graphql_select

type t = Types.cart_line_parent_relationship

(** The parent cart line. *)
let parent (sel : ('a, Types.cart_line) Selection.t) : ('a, t) Selection.t =
  Field.obj "parent" "CartLine" Field.(non_null named) sel

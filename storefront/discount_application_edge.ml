(** The object type [DiscountApplicationEdge].

An auto-generated type which holds one DiscountApplication and a cursor during pagination. *)

open Graphql_select

type t = Types.discount_application_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of DiscountApplicationEdge. *)
let node (sel : ('a, Types.discount_application) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "DiscountApplication" Field.(non_null named) sel

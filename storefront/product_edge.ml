(** The object type [ProductEdge].

An auto-generated type which holds one Product and a cursor during pagination. *)

open Graphql_select

type t = Types.product_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of ProductEdge. *)
let node (sel : ('a, Types.product) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Product" Field.(non_null named) sel

(** The object type [PageEdge].

An auto-generated type which holds one Page and a cursor during pagination. *)

open Graphql_select

type t = Types.page_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of PageEdge. *)
let node (sel : ('a, Types.page) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Page" Field.(non_null named) sel

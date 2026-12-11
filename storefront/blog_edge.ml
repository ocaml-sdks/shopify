(** The object type [BlogEdge].

An auto-generated type which holds one Blog and a cursor during pagination. *)

open Graphql_select

type t = Types.blog_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of BlogEdge. *)
let node (sel : ('a, Types.blog) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Blog" Field.(non_null named) sel

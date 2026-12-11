(** The object type [MetaobjectEdge].

An auto-generated type which holds one Metaobject and a cursor during pagination. *)

open Graphql_select

type t = Types.metaobject_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of MetaobjectEdge. *)
let node (sel : ('a, Types.metaobject) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Metaobject" Field.(non_null named) sel

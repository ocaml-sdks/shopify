(** The object type [MediaEdge].

An auto-generated type which holds one Media and a cursor during pagination. *)

open Graphql_select

type t = Types.media_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of MediaEdge. *)
let node (sel : ('a, Types.media) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Media" Field.(non_null named) sel

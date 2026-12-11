(** The object type [ImageEdge].

An auto-generated type which holds one Image and a cursor during pagination. *)

open Graphql_select

type t = Types.image_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of ImageEdge. *)
let node (sel : ('a, Types.image) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Image" Field.(non_null named) sel

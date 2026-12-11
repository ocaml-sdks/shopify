(** The object type [LocationEdge].

An auto-generated type which holds one Location and a cursor during pagination. *)

open Graphql_select

type t = Types.location_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of LocationEdge. *)
let node (sel : ('a, Types.location) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Location" Field.(non_null named) sel

(** The object type [StringEdge].

An auto-generated type which holds one String and a cursor during pagination. *)

open Graphql_select

type t = Types.string_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of StringEdge. *)
let node : (string, t) Selection.t =
  Field.scalar "node" "String" Field.(non_null named) Jsont.string

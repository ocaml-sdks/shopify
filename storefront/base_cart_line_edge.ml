(** The object type [BaseCartLineEdge].

An auto-generated type which holds one BaseCartLine and a cursor during pagination. *)

open Graphql_select

type t = Types.base_cart_line_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of BaseCartLineEdge. *)
let node (sel : ('a, Types.base_cart_line) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "BaseCartLine" Field.(non_null named) sel

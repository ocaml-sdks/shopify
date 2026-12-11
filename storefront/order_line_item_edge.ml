(** The object type [OrderLineItemEdge].

An auto-generated type which holds one OrderLineItem and a cursor during pagination. *)

open Graphql_select

type t = Types.order_line_item_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of OrderLineItemEdge. *)
let node (sel : ('a, Types.order_line_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "OrderLineItem" Field.(non_null named) sel

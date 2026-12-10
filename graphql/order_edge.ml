(** The object type [OrderEdge].

An auto-generated type which holds one Order and a cursor during pagination. *)

open Graphql_select

type t = Types.order_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of OrderEdge. *)
let node (sel : ('a, Types.order) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "Order" Field.(non_null named) sel

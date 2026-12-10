(** The object type [InventoryItemEdge].

An auto-generated type which holds one InventoryItem and a cursor during pagination. *)

open Graphql_select

type t = Types.inventory_item_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of InventoryItemEdge. *)
let node (sel : ('a, Types.inventory_item) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "InventoryItem" Field.(non_null named) sel

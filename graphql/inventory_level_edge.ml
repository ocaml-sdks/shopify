(** The object type [InventoryLevelEdge].

An auto-generated type which holds one InventoryLevel and a cursor during pagination. *)

open Graphql_select

type t = Types.inventory_level_edge

(** The position of each node in an array, used in {{:https://shopify.dev/api/usage/pagination-graphql} pagination}. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of InventoryLevelEdge. *)
let node (sel : ('a, Types.inventory_level) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "InventoryLevel" Field.(non_null named) sel

(** The object type [InventoryItemConnection].

An auto-generated type for paginating through multiple InventoryItems. *)

open Graphql_select

type t = Types.inventory_item_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The connection between the node and its parent. Each edge contains a minimum of the edge's cursor and the node. *)
let edges (sel : ('a, Types.inventory_item_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "InventoryItemEdge"
    Field.(non_null (list (non_null named)))
    sel

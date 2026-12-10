(** The object type [FulfillmentOrderLineItemConnection].

An auto-generated type for paginating through multiple FulfillmentOrderLineItems. *)

open Graphql_select

type t = Types.fulfillment_order_line_item_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** The connection between the node and its parent. Each edge contains a minimum of the edge's cursor and the node. *)
let edges (sel : ('a, Types.fulfillment_order_line_item_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "FulfillmentOrderLineItemEdge"
    Field.(non_null (list (non_null named)))
    sel

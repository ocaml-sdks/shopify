(** The object type [OrderLineItemConnection].

An auto-generated type for paginating through multiple OrderLineItems. *)

open Graphql_select

type t = Types.order_line_item_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.order_line_item_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "OrderLineItemEdge"
    Field.(non_null (list (non_null named)))
    sel

(** The object type [FulfillmentLineItemConnection].

An auto-generated type for paginating through multiple FulfillmentLineItems. *)

open Graphql_select

type t = Types.fulfillment_line_item_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.fulfillment_line_item_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "FulfillmentLineItemEdge"
    Field.(non_null (list (non_null named)))
    sel

(** The object type [QuantityPriceBreakConnection].

An auto-generated type for paginating through multiple QuantityPriceBreaks. *)

open Graphql_select

type t = Types.quantity_price_break_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.quantity_price_break_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "QuantityPriceBreakEdge"
    Field.(non_null (list (non_null named)))
    sel

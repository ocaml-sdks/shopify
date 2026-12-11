(** The object type [CartDeliveryGroupConnection].

An auto-generated type for paginating through multiple CartDeliveryGroups. *)

open Graphql_select

type t = Types.cart_delivery_group_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.cart_delivery_group_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "CartDeliveryGroupEdge"
    Field.(non_null (list (non_null named)))
    sel

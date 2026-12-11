(** The object type [SellingPlanAllocationConnection].

An auto-generated type for paginating through multiple SellingPlanAllocations. *)

open Graphql_select

type t = Types.selling_plan_allocation_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.selling_plan_allocation_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "SellingPlanAllocationEdge"
    Field.(non_null (list (non_null named)))
    sel

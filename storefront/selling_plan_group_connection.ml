(** The object type [SellingPlanGroupConnection].

An auto-generated type for paginating through multiple SellingPlanGroups. *)

open Graphql_select

type t = Types.selling_plan_group_connection
(* [nodes] and [pageInfo] are Connection's: [Connection.nodes], [Connection.page_info]. *)

(** A list of edges. *)
let edges (sel : ('a, Types.selling_plan_group_edge) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "edges" "SellingPlanGroupEdge"
    Field.(non_null (list (non_null named)))
    sel

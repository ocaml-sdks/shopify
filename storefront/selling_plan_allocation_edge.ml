(** The object type [SellingPlanAllocationEdge].

An auto-generated type which holds one SellingPlanAllocation and a cursor during pagination. *)

open Graphql_select

type t = Types.selling_plan_allocation_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of SellingPlanAllocationEdge. *)
let node (sel : ('a, Types.selling_plan_allocation) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "SellingPlanAllocation" Field.(non_null named) sel

(** The object type [SellingPlanEdge].

An auto-generated type which holds one SellingPlan and a cursor during pagination. *)

open Graphql_select

type t = Types.selling_plan_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of SellingPlanEdge. *)
let node (sel : ('a, Types.selling_plan) Selection.t) : ('a, t) Selection.t =
  Field.obj "node" "SellingPlan" Field.(non_null named) sel

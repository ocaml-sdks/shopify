(** The object type [SellingPlanGroupEdge].

An auto-generated type which holds one SellingPlanGroup and a cursor during pagination. *)

open Graphql_select

type t = Types.selling_plan_group_edge

(** A cursor for use in pagination. *)
let cursor : (string, t) Selection.t =
  Field.scalar "cursor" "String" Field.(non_null named) Jsont.string

(** The item at the end of SellingPlanGroupEdge. *)
let node (sel : ('a, Types.selling_plan_group) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "node" "SellingPlanGroup" Field.(non_null named) sel

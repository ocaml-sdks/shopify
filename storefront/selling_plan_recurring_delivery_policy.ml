(** The object type [SellingPlanRecurringDeliveryPolicy].

The recurring delivery policy for the selling plan. *)

open Graphql_select

type t = Types.selling_plan_recurring_delivery_policy

(** The delivery frequency, it can be either: day, week, month or year. *)
let interval : (Types.selling_plan_interval, t) Selection.t =
  Field.scalar "interval" "SellingPlanInterval"
    Field.(non_null named)
    Selling_plan_interval.jsont

(** The number of intervals between deliveries. *)
let interval_count : (int, t) Selection.t =
  Field.scalar "intervalCount" "Int" Field.(non_null named) Scalar.small_int

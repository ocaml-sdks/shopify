(** The object type [SellingPlanPriceAdjustment].

Represents by how much the price of a variant associated with a selling plan is adjusted. Each variant can have up to two price adjustments. If a variant has multiple price adjustments, then the first price adjustment applies when the variant is initially purchased. The second price adjustment applies after a certain number of orders (specified by the [orderCount] field) are made. If a selling plan doesn't have any price adjustments, then the unadjusted price of the variant is the effective price. *)

open Graphql_select

type t = Types.selling_plan_price_adjustment

(** The type of price adjustment. An adjustment value can have one of three types: percentage, amount off, or a new price. *)
let adjustment_value
    (sel : ('a, Types.selling_plan_price_adjustment_value) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "adjustmentValue" "SellingPlanPriceAdjustmentValue"
    Field.(non_null named)
    sel

(** The number of orders that the price adjustment applies to. If the price adjustment always applies, then this field is [null]. *)
let order_count : (int option, t) Selection.t =
  Field.scalar "orderCount" "Int" Field.named Scalar.small_int

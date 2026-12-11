(** The object type [SellingPlanFixedAmountPriceAdjustment].

A fixed amount that's deducted from the original variant price. For example, $10.00 off. *)

open Graphql_select

type t = Types.selling_plan_fixed_amount_price_adjustment

(** The money value of the price adjustment. *)
let adjustment_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "adjustmentAmount" "MoneyV2" Field.(non_null named) sel

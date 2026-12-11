(** The object type [SellingPlanPercentagePriceAdjustment].

A percentage amount that's deducted from the original variant price. For example, 10% off. *)

open Graphql_select

type t = Types.selling_plan_percentage_price_adjustment

(** The percentage value of the price adjustment. *)
let adjustment_percentage : (float, t) Selection.t =
  Field.scalar "adjustmentPercentage" "Float"
    Field.(non_null named)
    Jsont.number

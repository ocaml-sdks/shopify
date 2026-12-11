(** The object type [SellingPlanFixedPriceAdjustment].

A fixed price adjustment for a variant that's purchased with a selling plan. *)

open Graphql_select

type t = Types.selling_plan_fixed_price_adjustment

(** A new price of the variant when it's purchased with the selling plan. *)
let price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "price" "MoneyV2" Field.(non_null named) sel

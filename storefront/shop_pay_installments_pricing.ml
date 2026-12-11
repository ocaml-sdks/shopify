(** The object type [ShopPayInstallmentsPricing].

The result for a Shop Pay Installments pricing request. *)

open Graphql_select

type t = Types.shop_pay_installments_pricing

(** The financing plans available for the given price range. *)
let financing_plans
    (sel : ('a, Types.shop_pay_installments_financing_plan) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "financingPlans" "ShopPayInstallmentsFinancingPlan"
    Field.(non_null (list (non_null named)))
    sel

(** The maximum price to qualify for financing. *)
let max_price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "maxPrice" "MoneyV2" Field.(non_null named) sel

(** The minimum price to qualify for financing. *)
let min_price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "minPrice" "MoneyV2" Field.(non_null named) sel

(** The object type [SellingPlanAllocationPriceAdjustment].

The resulting prices for variants when they're purchased with a specific selling plan. *)

open Graphql_select

type t = Types.selling_plan_allocation_price_adjustment

(** The price of the variant when it's purchased without a selling plan for the same number of deliveries. For example, if a customer purchases 6 deliveries of $10.00 granola separately, then the price is 6 x $10.00 = $60.00. *)
let compare_at_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "compareAtPrice" "MoneyV2" Field.(non_null named) sel

(** The effective price for a single delivery. For example, for a prepaid subscription plan that includes 6 deliveries at the price of $48.00, the per delivery price is $8.00. *)
let per_delivery_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "perDeliveryPrice" "MoneyV2" Field.(non_null named) sel

(** The price of the variant when it's purchased with a selling plan For example, for a prepaid subscription plan that includes 6 deliveries of $10.00 granola, where the customer gets 20% off, the price is 6 x $10.00 x 0.80 = $48.00. *)
let price (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "price" "MoneyV2" Field.(non_null named) sel

(** The resulting price per unit for the variant associated with the selling plan. If the variant isn't sold by quantity or measurement, then this field returns [null]. *)
let unit_price (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "unitPrice" "MoneyV2" Field.named sel

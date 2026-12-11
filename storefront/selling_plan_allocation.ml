(** The object type [SellingPlanAllocation].

Links a {{:https://shopify.dev/docs/api/storefront/current/objects/ProductVariant} [ProductVariant]} to a {{:https://shopify.dev/docs/api/storefront/current/objects/SellingPlan} [SellingPlan]}, providing the pricing details for that specific combination. Each allocation includes the checkout charge amount, any remaining balance due for the purchase, and up to two price adjustments that show how the selling plan affects the variant's price.

Selling plan allocations are available on product variants and {{:https://shopify.dev/docs/api/storefront/current/objects/CartLine} cart lines}, enabling storefronts to display information such as subscription or purchase option pricing before and during checkout. *)

open Graphql_select

type t = Types.selling_plan_allocation

(** The checkout charge amount due for the purchase. *)
let checkout_charge_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "checkoutChargeAmount" "MoneyV2" Field.(non_null named) sel

(** A list of price adjustments, with a maximum of two. When there are two, the first price adjustment goes into effect at the time of purchase, while the second one starts after a certain number of orders. A price adjustment represents how a selling plan affects pricing when a variant is purchased with a selling plan. Prices display in the customer's currency if the shop is configured for it. *)
let price_adjustments
    (sel : ('a, Types.selling_plan_allocation_price_adjustment) Selection.t) :
    ('a list, t) Selection.t =
  Field.obj "priceAdjustments" "SellingPlanAllocationPriceAdjustment"
    Field.(non_null (list (non_null named)))
    sel

(** The remaining balance charge amount due for the purchase. *)
let remaining_balance_charge_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "remainingBalanceChargeAmount" "MoneyV2" Field.(non_null named) sel

(** A representation of how products and variants can be sold and purchased. For example, an individual selling plan could be '6 weeks of prepaid granola, delivered weekly'. *)
let selling_plan (sel : ('a, Types.selling_plan) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "sellingPlan" "SellingPlan" Field.(non_null named) sel

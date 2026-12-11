(** The object type [CartEstimatedCost].

The estimated costs that the buyer pays at checkout. Uses {{:https://shopify.dev/docs/api/storefront/current/objects/CartBuyerIdentity} [CartBuyerIdentity]} to determine {{:https://shopify.dev/docs/custom-storefronts/internationalization/international-pricing} international pricing}.

Includes the subtotal, total amount, duties, and taxes. The {{:https://shopify.dev/docs/api/storefront/current/objects/CartEstimatedCost#field-CartEstimatedCost.fields.checkoutChargeAmount} [checkoutChargeAmount]} field excludes deferred payments that are charged later, making it useful for displaying what the customer pays immediately. *)

open Graphql_select

type t = Types.cart_estimated_cost

(** The estimated amount, before taxes and discounts, for the customer to pay at checkout. The checkout charge amount doesn't include any deferred payments that'll be paid at a later date. If the cart has no deferred payments, then the checkout charge amount is equivalent to[subtotal_amount]. *)
let checkout_charge_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "checkoutChargeAmount" "MoneyV2" Field.(non_null named) sel

(** The estimated amount, before taxes and discounts, for the customer to pay. *)
let subtotal_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subtotalAmount" "MoneyV2" Field.(non_null named) sel

(** The estimated total amount for the customer to pay. *)
let total_amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "totalAmount" "MoneyV2" Field.(non_null named) sel

(** The estimated duty amount for the customer to pay at checkout. *)
let total_duty_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalDutyAmount" "MoneyV2" Field.named sel

(** The estimated tax amount for the customer to pay at checkout. *)
let total_tax_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "totalTaxAmount" "MoneyV2" Field.named sel

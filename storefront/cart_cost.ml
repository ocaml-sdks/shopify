(** The object type [CartCost].

The estimated costs that a buyer will pay at checkout. The [Cart] object's {{:https://shopify.dev/docs/api/storefront/current/objects/Cart#field-Cart.fields.cost} [cost]} field returns this. The costs are subject to change and changes will be reflected at checkout. Costs reflect {{:https://shopify.dev/docs/storefronts/headless/building-with-the-storefront-api/markets/international-pricing} international pricing} based on the buyer's context.

Amounts include the subtotal before taxes and cart-level discounts, the checkout charge amount excluding deferred payments, and the total. The subtotal and total amounts each include a corresponding boolean field indicating whether the value is an estimate. *)

open Graphql_select

type t = Types.cart_cost

(** The estimated amount, before taxes and discounts, for the customer to pay at checkout. The checkout charge amount doesn't include any deferred payments that'll be paid at a later date. If the cart has no deferred payments, then the checkout charge amount is equivalent to [subtotalAmount]. *)
let checkout_charge_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "checkoutChargeAmount" "MoneyV2" Field.(non_null named) sel

(** The amount, before taxes and cart-level discounts, for the customer to pay. *)
let subtotal_amount (sel : ('a, Types.money_v2) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "subtotalAmount" "MoneyV2" Field.(non_null named) sel

(** Whether the subtotal amount is estimated. *)
let subtotal_amount_estimated : (bool, t) Selection.t =
  Field.scalar "subtotalAmountEstimated" "Boolean"
    Field.(non_null named)
    Jsont.bool

(** The total amount for the customer to pay. *)
let total_amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t
    =
  Field.obj "totalAmount" "MoneyV2" Field.(non_null named) sel

(** Whether the total amount is estimated. *)
let total_amount_estimated : (bool, t) Selection.t =
  Field.scalar "totalAmountEstimated" "Boolean"
    Field.(non_null named)
    Jsont.bool

include (
  struct
    let total_duty_amount (sel : ('a, Types.money_v2) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "totalDutyAmount" "MoneyV2" Field.named sel
  end :
    sig
      val total_duty_amount :
        ('a, Types.money_v2) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Tax and duty amounts are no longer available and will be removed in a \
         future version.\n\
         Please see [the \
         changelog](https://shopify.dev/changelog/tax-and-duties-are-deprecated-in-storefront-cart-api)\n\
         for more information.\n"]
      (** The duty amount for the customer to pay at checkout. *)
    end)

include (
  struct
    let total_duty_amount_estimated : (bool, t) Selection.t =
      Field.scalar "totalDutyAmountEstimated" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val total_duty_amount_estimated : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Tax and duty amounts are no longer available and will be removed in a \
         future version.\n\
         Please see [the \
         changelog](https://shopify.dev/changelog/tax-and-duties-are-deprecated-in-storefront-cart-api)\n\
         for more information.\n"]
      (** Whether the total duty amount is estimated. *)
    end)

include (
  struct
    let total_tax_amount (sel : ('a, Types.money_v2) Selection.t) :
        ('a option, t) Selection.t =
      Field.obj "totalTaxAmount" "MoneyV2" Field.named sel
  end :
    sig
      val total_tax_amount :
        ('a, Types.money_v2) Selection.t -> ('a option, t) Selection.t
      [@@ocaml.deprecated
        "Tax and duty amounts are no longer available and will be removed in a \
         future version.\n\
         Please see [the \
         changelog](https://shopify.dev/changelog/tax-and-duties-are-deprecated-in-storefront-cart-api)\n\
         for more information.\n"]
      (** The tax amount for the customer to pay at checkout. *)
    end)

include (
  struct
    let total_tax_amount_estimated : (bool, t) Selection.t =
      Field.scalar "totalTaxAmountEstimated" "Boolean"
        Field.(non_null named)
        Jsont.bool
  end :
    sig
      val total_tax_amount_estimated : (bool, t) Selection.t
      [@@ocaml.deprecated
        "Tax and duty amounts are no longer available and will be removed in a \
         future version.\n\
         Please see [the \
         changelog](https://shopify.dev/changelog/tax-and-duties-are-deprecated-in-storefront-cart-api)\n\
         for more information.\n"]
      (** Whether the total tax amount is estimated. *)
    end)

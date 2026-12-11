(** The object type [ShopPayPaymentRequestTotalShippingPrice].

Represents a shipping total for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_total_shipping_price

(** The discounts for the shipping total. *)
let discounts (sel : ('a, Types.shop_pay_payment_request_discount) Selection.t)
    : ('a list, t) Selection.t =
  Field.obj "discounts" "ShopPayPaymentRequestDiscount"
    Field.(non_null (list (non_null named)))
    sel

(** The final total for the shipping total. *)
let final_total (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "finalTotal" "MoneyV2" Field.(non_null named) sel

(** The original total for the shipping total. *)
let original_total (sel : ('a, Types.money_v2) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "originalTotal" "MoneyV2" Field.named sel

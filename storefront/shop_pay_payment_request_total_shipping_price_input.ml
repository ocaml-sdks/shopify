(** The input object [ShopPayPaymentRequestTotalShippingPriceInput].

The input fields to create a shipping total for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_total_shipping_price_input

(** [make ()] is the input object with the fields given.

{ul
 {- [discounts]: The discounts for the shipping total.

The input must not contain more than [250] values.}
 {- [original_total]: The original total for the shipping total.}
 {- [final_total]: The final total for the shipping total.}} *)
let make ?discounts ?original_total ?final_total () : t =
  Input.make
    [
      Input.opt "discounts" (Jsont.list Input.jsont)
        (discounts : Types.shop_pay_payment_request_discount_input list option);
      Input.opt "originalTotal" Input.jsont
        (original_total : Types.money_input option);
      Input.opt "finalTotal" Input.jsont
        (final_total : Types.money_input option);
    ]

(** [clear_discounts t] is [t] with [discounts] set to [null]. *)
let clear_discounts (t : t) : t = Input.clear "discounts" t

(** [clear_original_total t] is [t] with [originalTotal] set to [null]. *)
let clear_original_total (t : t) : t = Input.clear "originalTotal" t

(** [clear_final_total t] is [t] with [finalTotal] set to [null]. *)
let clear_final_total (t : t) : t = Input.clear "finalTotal" t

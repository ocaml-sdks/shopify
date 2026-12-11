(** The input object [ShopPayPaymentRequestDiscountInput].

The input fields to create a discount for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_discount_input

(** [make ()] is the input object with the fields given.

{ul
 {- [label]: The label of the discount.}
 {- [amount]: The amount of the discount.}} *)
let make ?label ?amount () : t =
  Input.make
    [
      Input.opt "label" Jsont.string label;
      Input.opt "amount" Input.jsont (amount : Types.money_input option);
    ]

(** [clear_label t] is [t] with [label] set to [null]. *)
let clear_label (t : t) : t = Input.clear "label" t

(** [clear_amount t] is [t] with [amount] set to [null]. *)
let clear_amount (t : t) : t = Input.clear "amount" t

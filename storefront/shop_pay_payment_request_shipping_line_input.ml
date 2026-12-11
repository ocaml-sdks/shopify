(** The input object [ShopPayPaymentRequestShippingLineInput].

The input fields to create a shipping line for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_shipping_line_input

(** [make ()] is the input object with the fields given.

{ul
 {- [code]: The code of the shipping line.}
 {- [label]: The label of the shipping line.}
 {- [amount]: The amount for the shipping line.}} *)
let make ?code ?label ?amount () : t =
  Input.make
    [
      Input.opt "code" Jsont.string code;
      Input.opt "label" Jsont.string label;
      Input.opt "amount" Input.jsont (amount : Types.money_input option);
    ]

(** [clear_code t] is [t] with [code] set to [null]. *)
let clear_code (t : t) : t = Input.clear "code" t

(** [clear_label t] is [t] with [label] set to [null]. *)
let clear_label (t : t) : t = Input.clear "label" t

(** [clear_amount t] is [t] with [amount] set to [null]. *)
let clear_amount (t : t) : t = Input.clear "amount" t

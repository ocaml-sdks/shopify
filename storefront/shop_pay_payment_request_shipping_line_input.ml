(** The input object [ShopPayPaymentRequestShippingLineInput].

The input fields to create a shipping line for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_shipping_line_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_code]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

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

(** [clear_code t] is [t] with the field [code] set to [null], whatever [make] gave it. This is not the same as leaving [~code] out of [make]: see {!make}. *)
let clear_code (t : t) : t = Input.clear "code" t

(** [clear_label t] is [t] with the field [label] set to [null], whatever [make] gave it. This is not the same as leaving [~label] out of [make]: see {!make}. *)
let clear_label (t : t) : t = Input.clear "label" t

(** [clear_amount t] is [t] with the field [amount] set to [null], whatever [make] gave it. This is not the same as leaving [~amount] out of [make]: see {!make}. *)
let clear_amount (t : t) : t = Input.clear "amount" t

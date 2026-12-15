(** The input object [ShopPayPaymentRequestDeliveryMethodInput].

The input fields to create a delivery method for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_delivery_method_input

(** [make ()] is the input object with the fields given.

A field whose argument is not given is left out of the object. To send it as [null] instead, pass the object to the field's [clear_] function: [make () |> clear_code]. The two differ: a mutation that updates an object often keeps a value whose field is left out, and erases one whose field is [null].

{ul
 {- [code]: The code of the delivery method.}
 {- [label]: The label of the delivery method.}
 {- [detail]: The detail of the delivery method.}
 {- [amount]: The amount for the delivery method.}
 {- [min_delivery_date]: The minimum delivery date for the delivery method.}
 {- [max_delivery_date]: The maximum delivery date for the delivery method.}
 {- [delivery_expectation_label]: The detail about when the delivery may be expected.}} *)
let make ?code ?label ?detail ?amount ?min_delivery_date ?max_delivery_date
    ?delivery_expectation_label () : t =
  Input.make
    [
      Input.opt "code" Jsont.string code;
      Input.opt "label" Jsont.string label;
      Input.opt "detail" Jsont.string detail;
      Input.opt "amount" Input.jsont (amount : Types.money_input option);
      Input.opt "minDeliveryDate" Iso8601_date_time.jsont min_delivery_date;
      Input.opt "maxDeliveryDate" Iso8601_date_time.jsont max_delivery_date;
      Input.opt "deliveryExpectationLabel" Jsont.string
        delivery_expectation_label;
    ]

(** [clear_code t] is [t] with the field [code] set to [null], whatever [make] gave it. This is not the same as leaving [~code] out of [make]: see {!make}. *)
let clear_code (t : t) : t = Input.clear "code" t

(** [clear_label t] is [t] with the field [label] set to [null], whatever [make] gave it. This is not the same as leaving [~label] out of [make]: see {!make}. *)
let clear_label (t : t) : t = Input.clear "label" t

(** [clear_detail t] is [t] with the field [detail] set to [null], whatever [make] gave it. This is not the same as leaving [~detail] out of [make]: see {!make}. *)
let clear_detail (t : t) : t = Input.clear "detail" t

(** [clear_amount t] is [t] with the field [amount] set to [null], whatever [make] gave it. This is not the same as leaving [~amount] out of [make]: see {!make}. *)
let clear_amount (t : t) : t = Input.clear "amount" t

(** [clear_min_delivery_date t] is [t] with the field [minDeliveryDate] set to [null], whatever [make] gave it. This is not the same as leaving [~min_delivery_date] out of [make]: see {!make}. *)
let clear_min_delivery_date (t : t) : t = Input.clear "minDeliveryDate" t

(** [clear_max_delivery_date t] is [t] with the field [maxDeliveryDate] set to [null], whatever [make] gave it. This is not the same as leaving [~max_delivery_date] out of [make]: see {!make}. *)
let clear_max_delivery_date (t : t) : t = Input.clear "maxDeliveryDate" t

(** [clear_delivery_expectation_label t] is [t] with the field [deliveryExpectationLabel] set to [null], whatever [make] gave it. This is not the same as leaving [~delivery_expectation_label] out of [make]: see {!make}. *)
let clear_delivery_expectation_label (t : t) : t =
  Input.clear "deliveryExpectationLabel" t

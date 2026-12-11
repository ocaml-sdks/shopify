(** The input object [ShopPayPaymentRequestDeliveryMethodInput].

The input fields to create a delivery method for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_delivery_method_input

(** [make ()] is the input object with the fields given.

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

(** [clear_code t] is [t] with [code] set to [null]. *)
let clear_code (t : t) : t = Input.clear "code" t

(** [clear_label t] is [t] with [label] set to [null]. *)
let clear_label (t : t) : t = Input.clear "label" t

(** [clear_detail t] is [t] with [detail] set to [null]. *)
let clear_detail (t : t) : t = Input.clear "detail" t

(** [clear_amount t] is [t] with [amount] set to [null]. *)
let clear_amount (t : t) : t = Input.clear "amount" t

(** [clear_min_delivery_date t] is [t] with [minDeliveryDate] set to [null]. *)
let clear_min_delivery_date (t : t) : t = Input.clear "minDeliveryDate" t

(** [clear_max_delivery_date t] is [t] with [maxDeliveryDate] set to [null]. *)
let clear_max_delivery_date (t : t) : t = Input.clear "maxDeliveryDate" t

(** [clear_delivery_expectation_label t] is [t] with [deliveryExpectationLabel] set to [null]. *)
let clear_delivery_expectation_label (t : t) : t =
  Input.clear "deliveryExpectationLabel" t

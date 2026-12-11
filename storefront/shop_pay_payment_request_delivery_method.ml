(** The object type [ShopPayPaymentRequestDeliveryMethod].

Represents a delivery method for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_delivery_method

(** The amount for the delivery method. *)
let amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "amount" "MoneyV2" Field.(non_null named) sel

(** The code of the delivery method. *)
let code : (string, t) Selection.t =
  Field.scalar "code" "String" Field.(non_null named) Jsont.string

(** The detail about when the delivery may be expected. *)
let delivery_expectation_label : (string option, t) Selection.t =
  Field.scalar "deliveryExpectationLabel" "String" Field.named Jsont.string

(** The detail of the delivery method. *)
let detail : (string option, t) Selection.t =
  Field.scalar "detail" "String" Field.named Jsont.string

(** The label of the delivery method. *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string

(** The maximum delivery date for the delivery method. *)
let max_delivery_date : (Types.iso8601_date_time option, t) Selection.t =
  Field.scalar "maxDeliveryDate" "ISO8601DateTime" Field.named
    Iso8601_date_time.jsont

(** The minimum delivery date for the delivery method. *)
let min_delivery_date : (Types.iso8601_date_time option, t) Selection.t =
  Field.scalar "minDeliveryDate" "ISO8601DateTime" Field.named
    Iso8601_date_time.jsont

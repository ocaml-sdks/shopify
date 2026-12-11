(** The object type [ShopPayPaymentRequestShippingLine].

Represents a shipping line for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_shipping_line

(** The amount for the shipping line. *)
let amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "amount" "MoneyV2" Field.(non_null named) sel

(** The code of the shipping line. *)
let code : (string, t) Selection.t =
  Field.scalar "code" "String" Field.(non_null named) Jsont.string

(** The label of the shipping line. *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string

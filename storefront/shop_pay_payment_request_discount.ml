(** The object type [ShopPayPaymentRequestDiscount].

Represents a discount for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_discount

(** The amount of the discount. *)
let amount (sel : ('a, Types.money_v2) Selection.t) : ('a, t) Selection.t =
  Field.obj "amount" "MoneyV2" Field.(non_null named) sel

(** The label of the discount. *)
let label : (string, t) Selection.t =
  Field.scalar "label" "String" Field.(non_null named) Jsont.string

(** The object type [ShopPayPaymentRequestReceipt].

Represents a receipt for a Shop Pay payment request. *)

open Graphql_select

type t = Types.shop_pay_payment_request_receipt

(** The payment request object. *)
let payment_request (sel : ('a, Types.shop_pay_payment_request) Selection.t) :
    ('a, t) Selection.t =
  Field.obj "paymentRequest" "ShopPayPaymentRequest" Field.(non_null named) sel

(** The processing status. *)
let processing_status_type : (string, t) Selection.t =
  Field.scalar "processingStatusType" "String"
    Field.(non_null named)
    Jsont.string

(** The Shop user that authorized the payment request. *)
let shop_user (sel : ('a, Types.shop_pay_payment_request_shop_user) Selection.t)
    : ('a option, t) Selection.t =
  Field.obj "shopUser" "ShopPayPaymentRequestShopUser" Field.named sel

(** The token of the receipt. *)
let token : (string, t) Selection.t =
  Field.scalar "token" "String" Field.(non_null named) Jsont.string

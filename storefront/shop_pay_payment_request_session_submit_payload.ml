(** The object type [ShopPayPaymentRequestSessionSubmitPayload].

Return type for [shopPayPaymentRequestSessionSubmit] mutation. *)

open Graphql_select

type t = Types.shop_pay_payment_request_session_submit_payload

(** The checkout on which the payment was applied. *)
let payment_request_receipt
    (sel : ('a, Types.shop_pay_payment_request_receipt) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "paymentRequestReceipt" "ShopPayPaymentRequestReceipt" Field.named
    sel

(** Error codes for failed Shop Pay payment request session mutations. *)
let user_errors
    (sel :
      ( 'a,
        Types.user_errors_shop_pay_payment_request_session_user_errors )
      Selection.t) : ('a list, t) Selection.t =
  Field.obj "userErrors" "UserErrorsShopPayPaymentRequestSessionUserErrors"
    Field.(non_null (list (non_null named)))
    sel

(** The object type [ShopPayPaymentRequestSessionCreatePayload].

Return type for [shopPayPaymentRequestSessionCreate] mutation. *)

open Graphql_select

type t = Types.shop_pay_payment_request_session_create_payload

(** The new Shop Pay payment request session object. *)
let shop_pay_payment_request_session
    (sel : ('a, Types.shop_pay_payment_request_session) Selection.t) :
    ('a option, t) Selection.t =
  Field.obj "shopPayPaymentRequestSession" "ShopPayPaymentRequestSession"
    Field.named sel

(** Error codes for failed Shop Pay payment request session mutations. *)
let user_errors
    (sel :
      ( 'a,
        Types.user_errors_shop_pay_payment_request_session_user_errors )
      Selection.t) : ('a list, t) Selection.t =
  Field.obj "userErrors" "UserErrorsShopPayPaymentRequestSessionUserErrors"
    Field.(non_null (list (non_null named)))
    sel

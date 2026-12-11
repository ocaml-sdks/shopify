(** The object type [UserErrorsShopPayPaymentRequestSessionUserErrors].

Error codes for failed Shop Pay payment request session mutations. *)

open Graphql_select

type t = Types.user_errors_shop_pay_payment_request_session_user_errors

(** The error code. *)
let code :
    ( Types.user_errors_shop_pay_payment_request_session_user_errors_code option,
      t )
    Selection.t =
  Field.scalar "code" "UserErrorsShopPayPaymentRequestSessionUserErrorsCode"
    Field.named
    User_errors_shop_pay_payment_request_session_user_errors_code.jsont

(** The path to the input field that caused the error. *)
let field : (string list option, t) Selection.t =
  Field.scalar "field" "String" Field.(list (non_null named)) Jsont.string

(** The error message. *)
let message : (string, t) Selection.t =
  Field.scalar "message" "String" Field.(non_null named) Jsont.string

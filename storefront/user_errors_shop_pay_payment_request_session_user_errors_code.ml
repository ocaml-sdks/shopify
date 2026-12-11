(** The enum [UserErrorsShopPayPaymentRequestSessionUserErrorsCode].

Possible error codes that can be returned by [ShopPayPaymentRequestSessionUserErrors].

{ul
 {- [`PAYMENT_REQUEST_INVALID_INPUT]: Payment request input is invalid.}
 {- [`PAYMENT_REQUEST_NOT_FOUND]: Payment request not found.}
 {- [`IDEMPOTENCY_KEY_ALREADY_USED]: Idempotency key has already been used.}} *)

type t = Types.user_errors_shop_pay_payment_request_session_user_errors_code

let to_string : t -> string = function
  | `PAYMENT_REQUEST_INVALID_INPUT -> "PAYMENT_REQUEST_INVALID_INPUT"
  | `PAYMENT_REQUEST_NOT_FOUND -> "PAYMENT_REQUEST_NOT_FOUND"
  | `IDEMPOTENCY_KEY_ALREADY_USED -> "IDEMPOTENCY_KEY_ALREADY_USED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PAYMENT_REQUEST_INVALID_INPUT" -> `PAYMENT_REQUEST_INVALID_INPUT
  | "PAYMENT_REQUEST_NOT_FOUND" -> `PAYMENT_REQUEST_NOT_FOUND
  | "IDEMPOTENCY_KEY_ALREADY_USED" -> `IDEMPOTENCY_KEY_ALREADY_USED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"UserErrorsShopPayPaymentRequestSessionUserErrorsCode"
         ~dec:of_string ~enc:to_string Jsont.string))

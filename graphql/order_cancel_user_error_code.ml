(** The enum [OrderCancelUserErrorCode].

Possible error codes that can be returned by [OrderCancelUserError].

{ul
 {- [`NO_REFUND_PERMISSION]: An order refund was requested but the user does not have the refund_orders permission.}
 {- [`NO_REFUND_TO_STORE_CREDIT_PERMISSION]: An order refund was requested but the user does not have the refund_to_store_credit permission.}
 {- [`STORE_CREDIT_REFUND_EXPIRATION_IN_PAST]: A store credit order refund was requested but the expiration date is in the past.}
 {- [`STORE_CREDIT_REFUND_MISSING_CUSTOMER]: A store credit order refund was requested but the order has no customer.}
 {- [`STORE_CREDIT_REFUND_B2B_NOT_SUPPORTED]: A store credit order refund was requested but the order is a B2B order.}
 {- [`NOT_FOUND]: The record with the ID used as the input value couldn't be found.}
 {- [`INVALID]: The input value is invalid.}
 {- [`INTERNAL_ERROR]: Unexpected internal error happened.}} *)

type t = Types.order_cancel_user_error_code

let to_string : t -> string = function
  | `NO_REFUND_PERMISSION -> "NO_REFUND_PERMISSION"
  | `NO_REFUND_TO_STORE_CREDIT_PERMISSION ->
      "NO_REFUND_TO_STORE_CREDIT_PERMISSION"
  | `STORE_CREDIT_REFUND_EXPIRATION_IN_PAST ->
      "STORE_CREDIT_REFUND_EXPIRATION_IN_PAST"
  | `STORE_CREDIT_REFUND_MISSING_CUSTOMER ->
      "STORE_CREDIT_REFUND_MISSING_CUSTOMER"
  | `STORE_CREDIT_REFUND_B2B_NOT_SUPPORTED ->
      "STORE_CREDIT_REFUND_B2B_NOT_SUPPORTED"
  | `NOT_FOUND -> "NOT_FOUND"
  | `INVALID -> "INVALID"
  | `INTERNAL_ERROR -> "INTERNAL_ERROR"
  | `Unknown s -> s

let of_string : string -> t = function
  | "NO_REFUND_PERMISSION" -> `NO_REFUND_PERMISSION
  | "NO_REFUND_TO_STORE_CREDIT_PERMISSION" ->
      `NO_REFUND_TO_STORE_CREDIT_PERMISSION
  | "STORE_CREDIT_REFUND_EXPIRATION_IN_PAST" ->
      `STORE_CREDIT_REFUND_EXPIRATION_IN_PAST
  | "STORE_CREDIT_REFUND_MISSING_CUSTOMER" ->
      `STORE_CREDIT_REFUND_MISSING_CUSTOMER
  | "STORE_CREDIT_REFUND_B2B_NOT_SUPPORTED" ->
      `STORE_CREDIT_REFUND_B2B_NOT_SUPPORTED
  | "NOT_FOUND" -> `NOT_FOUND
  | "INVALID" -> `INVALID
  | "INTERNAL_ERROR" -> `INTERNAL_ERROR
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderCancelUserErrorCode" ~dec:of_string ~enc:to_string
         Jsont.string))

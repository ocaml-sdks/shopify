(** The enum [OrderDisplayFinancialStatus].

Represents the order's current financial status.

{ul
 {- [`PENDING]: Displayed as {b Pending}. Orders have this status when the payment provider needs time to complete the payment, or when manual payment methods are being used.}
 {- [`AUTHORIZED]: Displayed as {b Authorized}. The payment provider has validated the customer's payment information. This status appears only for manual payment capture and indicates payments should be captured before the authorization period expires.}
 {- [`PARTIALLY_PAID]: Displayed as {b Partially paid}. A payment was manually captured for the order with an amount less than the full order value.}
 {- [`PARTIALLY_REFUNDED]: Displayed as {b Partially refunded}. The amount refunded to a customer is less than the full amount paid for an order.}
 {- [`VOIDED]: Displayed as {b Voided}. An authorized but uncaptured payment was voided, releasing the hold on the funds. This is the payment's financial status and is distinct from the order's status: an order can remain open even when its payment is voided.}
 {- [`PAID]: Displayed as {b Paid}. Payment was automatically or manually captured, or the order was marked as paid.}
 {- [`REFUNDED]: Displayed as {b Refunded}. The full amount paid for an order was refunded to the customer.}
 {- [`EXPIRED]: Displayed as {b Expired}. Payment wasn't captured before the payment provider's deadline on an authorized order. Some payment providers use this status to indicate failed payment processing.}} *)

type t = Types.order_display_financial_status

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `AUTHORIZED -> "AUTHORIZED"
  | `PARTIALLY_PAID -> "PARTIALLY_PAID"
  | `PARTIALLY_REFUNDED -> "PARTIALLY_REFUNDED"
  | `VOIDED -> "VOIDED"
  | `PAID -> "PAID"
  | `REFUNDED -> "REFUNDED"
  | `EXPIRED -> "EXPIRED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "AUTHORIZED" -> `AUTHORIZED
  | "PARTIALLY_PAID" -> `PARTIALLY_PAID
  | "PARTIALLY_REFUNDED" -> `PARTIALLY_REFUNDED
  | "VOIDED" -> `VOIDED
  | "PAID" -> `PAID
  | "REFUNDED" -> `REFUNDED
  | "EXPIRED" -> `EXPIRED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderDisplayFinancialStatus" ~dec:of_string
         ~enc:to_string Jsont.string))

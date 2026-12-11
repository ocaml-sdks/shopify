(** The enum [OrderFinancialStatus].

Represents the order's current financial status.

{ul
 {- [`PENDING]: Displayed as {b Pending}.}
 {- [`AUTHORIZED]: Displayed as {b Authorized}.}
 {- [`PARTIALLY_PAID]: Displayed as {b Partially paid}.}
 {- [`PARTIALLY_REFUNDED]: Displayed as {b Partially refunded}.}
 {- [`VOIDED]: Displayed as {b Voided}.}
 {- [`PAID]: Displayed as {b Paid}.}
 {- [`REFUNDED]: Displayed as {b Refunded}.}} *)

type t = Types.order_financial_status

let to_string : t -> string = function
  | `PENDING -> "PENDING"
  | `AUTHORIZED -> "AUTHORIZED"
  | `PARTIALLY_PAID -> "PARTIALLY_PAID"
  | `PARTIALLY_REFUNDED -> "PARTIALLY_REFUNDED"
  | `VOIDED -> "VOIDED"
  | `PAID -> "PAID"
  | `REFUNDED -> "REFUNDED"
  | `Unknown s -> s

let of_string : string -> t = function
  | "PENDING" -> `PENDING
  | "AUTHORIZED" -> `AUTHORIZED
  | "PARTIALLY_PAID" -> `PARTIALLY_PAID
  | "PARTIALLY_REFUNDED" -> `PARTIALLY_REFUNDED
  | "VOIDED" -> `VOIDED
  | "PAID" -> `PAID
  | "REFUNDED" -> `REFUNDED
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"OrderFinancialStatus" ~dec:of_string ~enc:to_string
         Jsont.string))

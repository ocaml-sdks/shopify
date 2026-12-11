(** The enum [ShopPayInstallmentsLoan].

The loan type for a Shop Pay Installments Financing Plan Term.

{ul
 {- [`INTEREST]: An interest-bearing loan type.}
 {- [`SPLIT_PAY]: A split-pay loan type.}
 {- [`ZERO_PERCENT]: A zero-percent loan type.}} *)

type t = Types.shop_pay_installments_loan

let to_string : t -> string = function
  | `INTEREST -> "INTEREST"
  | `SPLIT_PAY -> "SPLIT_PAY"
  | `ZERO_PERCENT -> "ZERO_PERCENT"
  | `Unknown s -> s

let of_string : string -> t = function
  | "INTEREST" -> `INTEREST
  | "SPLIT_PAY" -> `SPLIT_PAY
  | "ZERO_PERCENT" -> `ZERO_PERCENT
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ShopPayInstallmentsLoan" ~dec:of_string ~enc:to_string
         Jsont.string))

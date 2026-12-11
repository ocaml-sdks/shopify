(** The enum [ShopPayInstallmentsFinancingPlanFrequency].

The payment frequency for a Shop Pay Installments Financing Plan.

{ul
 {- [`WEEKLY]: Weekly payment frequency.}
 {- [`MONTHLY]: Monthly payment frequency.}} *)

type t = Types.shop_pay_installments_financing_plan_frequency

let to_string : t -> string = function
  | `WEEKLY -> "WEEKLY"
  | `MONTHLY -> "MONTHLY"
  | `Unknown s -> s

let of_string : string -> t = function
  | "WEEKLY" -> `WEEKLY
  | "MONTHLY" -> `MONTHLY
  | s -> `Unknown s

let jsont : t Jsont.t =
  Jsont.rec'
    (lazy
      (Jsont.map ~kind:"ShopPayInstallmentsFinancingPlanFrequency"
         ~dec:of_string ~enc:to_string Jsont.string))
